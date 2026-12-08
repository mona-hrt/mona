// SPDX-FileCopyrightText: 2026 victorlecampagnard
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/controllers/notification_planner.dart';
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/views/home/settings/schedules/edit_schedule/edit_schedule_scheduling_page.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import '../../../data/providers/generic_repository_mock.dart';
import '../../../fixtures.dart';

void main() {
  const eight = TimeOfDay(hour: 8, minute: 0);
  const twoPm = TimeOfDay(hour: 14, minute: 0);
  const eightPm = TimeOfDay(hour: 20, minute: 0);

  // Before the first intake time, so that every slot of the day is still ahead.
  final now = DateTime(2026, 6, 1, 7, 0);

  late MedicationIntakeProvider intakes;
  late MedicationScheduleProvider schedules;

  setUpAll(tz.initializeTimeZones);

  /// Opens the page on a daily schedule whose [taken] times are already ticked.
  Future<void> openPage(
    WidgetTester tester, {
    required List<TimeOfDay> times,
    required List<TimeOfDay> taken,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final schedule = aMedicationSchedule(
      id: 1,
      scheduling: aDailyStrategy(intakeTimes: times),
    );
    final scheduleRepo = GenericRepositoryMock<MedicationSchedule>()
      ..insert(schedule);
    final intakeRepo = GenericRepositoryMock<MedicationIntake>();
    for (final (index, time) in taken.indexed) {
      intakeRepo.insert(aMedicationIntake(
        id: index + 1,
        scheduleId: 1,
        time: time,
        takenDateTime: now.toUtc(),
      ));
    }
    intakes = MedicationIntakeProvider(repository: intakeRepo);
    schedules = MedicationScheduleProvider(
      repository: scheduleRepo,
      preferences: await PreferencesService.init(),
    );

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: intakes),
        ChangeNotifierProvider.value(value: schedules),
      ],
      child: MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        ),
        home: EditScheduleSchedulingPage(schedule: schedule),
      ),
    ));
    await tester.pumpAndSettle();
  }

  Future<void> pickTime(WidgetTester tester, TimeOfDay time) async {
    await tester.tap(find.byIcon(Icons.keyboard_outlined));
    await tester.pumpAndSettle();
    final fields = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(fields.at(0), '${time.hour}'.padLeft(2, '0'));
    await tester.enterText(fields.at(1), '${time.minute}'.padLeft(2, '0'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  }

  Future<void> editTime(WidgetTester tester, String from, TimeOfDay to) async {
    await tester.tap(find.text(from));
    await tester.pumpAndSettle();
    await pickTime(tester, to);
  }

  Future<void> deleteTime(WidgetTester tester, int index) async {
    await tester.tap(find.byIcon(Symbols.delete_outline_rounded).at(index));
    await tester.pumpAndSettle();
  }

  Future<void> addTime(WidgetTester tester, TimeOfDay time) async {
    await tester.tap(find.text(t.addIntakeTime));
    await tester.pumpAndSettle();
    await pickTime(tester, time);
  }

  Future<void> save(WidgetTester tester) async {
    await tester.tap(find.text(t.save));
    await tester.pumpAndSettle();
  }

  /// What the home page shows: each slot's time and whether it is ticked.
  Map<String, bool> homeSlots() => {
        for (final IntakeSlot slot
            in SlotsBuilder(intakes, schedules).intakeSlots())
          '${slot.time!.hour}:${'${slot.time!.minute}'.padLeft(2, '0')}':
              slot.intake != null,
      };

  void testAtSevenAm(String name, Future<void> Function(WidgetTester) body) {
    testWidgets(
        name, (tester) => withClock(Clock.fixed(now), () => body(tester)));
  }

  testAtSevenAm('an edited time keeps its dose ticked', (tester) async {
    await openPage(tester, times: [eight, twoPm], taken: [eight]);

    await editTime(tester, '08:00', const TimeOfDay(hour: 7, minute: 40));
    await save(tester);

    expect(homeSlots(), {'7:40': true, '14:00': false});
  });

  testAtSevenAm('no reminder is planned today for the moved, taken dose',
      (tester) async {
    await openPage(tester, times: [eight], taken: [eight]);

    await editTime(tester, '08:00', const TimeOfDay(hour: 9, minute: 0));
    await save(tester);

    final next = NotificationPlanner(intakes, schedules)
        .planNotifications(maxScheduled: 1)
        .single;
    expect(next.dateTime, DateTime(2026, 6, 2, 9, 0));
  });

  testAtSevenAm('a time edited twice keeps its dose ticked', (tester) async {
    await openPage(tester, times: [eight], taken: [eight]);

    await editTime(tester, '08:00', const TimeOfDay(hour: 9, minute: 0));
    await editTime(tester, '09:00', const TimeOfDay(hour: 10, minute: 0));
    await save(tester);

    expect(homeSlots(), {'10:00': true});
  });

  testAtSevenAm('doses stay with their time when the order changes',
      (tester) async {
    await openPage(tester, times: [eight, twoPm], taken: [eight]);

    await editTime(tester, '08:00', eightPm);
    await save(tester);

    expect(homeSlots(), {'14:00': false, '20:00': true});
  });

  testAtSevenAm('removing a taken time does not tick another one',
      (tester) async {
    await openPage(tester, times: [eight, twoPm], taken: [twoPm]);

    await deleteTime(tester, 1);
    await save(tester);

    expect(homeSlots(), {'8:00': false});
  });

  testAtSevenAm('a dose moved onto a removed, taken time is not ticked',
      (tester) async {
    await openPage(tester, times: [eight, twoPm], taken: [twoPm]);

    await deleteTime(tester, 1);
    await editTime(tester, '08:00', twoPm);
    await save(tester);

    expect(homeSlots(), {'14:00': false});
  });

  testAtSevenAm('removing then adding a time is not treated as an edit',
      (tester) async {
    await openPage(tester, times: [eight], taken: [eight]);

    await deleteTime(tester, 0);
    await addTime(tester, eightPm);
    await save(tester);

    expect(homeSlots(), {'20:00': false});
  });

  testAtSevenAm('leaving without saving changes nothing', (tester) async {
    await openPage(tester, times: [eight], taken: [eight]);

    await editTime(tester, '08:00', const TimeOfDay(hour: 9, minute: 0));

    expect(intakes.intakes.single.scheduledTime, eight);
  });
}
