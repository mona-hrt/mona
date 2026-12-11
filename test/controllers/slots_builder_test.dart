// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';

import '../fixtures.dart';
import '../util/test_clock.dart';

@GenerateNiceMocks([
  MockSpec<MedicationIntakeProvider>(),
  MockSpec<MedicationScheduleProvider>(),
])
import 'slots_builder_test.mocks.dart';

void main() {
  late MockMedicationIntakeProvider intakes;
  late MockMedicationScheduleProvider schedules;
  late SlotsBuilder slotsBuilder;

  setUp(() {
    intakes = MockMedicationIntakeProvider();
    schedules = MockMedicationScheduleProvider();
    when(schedules.schedules).thenReturn([]);
    slotsBuilder = SlotsBuilder(intakes, schedules);
  });

  void withSchedules(List<MedicationSchedule> all) {
    when(schedules.schedules).thenReturn(all);
  }

  group('intakeSlots - IntervalDaysSchedule', () {
    test('returns exactly one slot', () {
      // Arrange
      final s = aMedicationSchedule(scheduling: anIntervalStrategy());
      withSchedules([s]);

      // Act
      final result = slotsBuilder.intakeSlots();

      // Assert
      expect(result, hasLength(1));
    });

    test('scheduled today, taken today -> taken with last intake attached', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 14));
      final intake = aMedicationIntake();
      withSchedules([
        aMedicationSchedule(
            scheduling: anIntervalStrategy(intervalDays: 7), startDate: start)
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any))
          .thenReturn(Date.today());
      when(intakes.getLastTakenIntakeForSchedule(any)).thenReturn(intake);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect([slot.status, slot.intake], [ScheduleStatus.taken, intake]);
    });
  });

  group('intakeSlots - DynamicIntervalSchedule', () {
    test('missed dose -> overdue status', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 30));
      withSchedules([
        aMedicationSchedule(
          scheduling: aDynamicIntervalStrategy(intervalDays: 5),
          startDate: start,
        )
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any))
          .thenReturn(Date.today().subtract(const Duration(days: 6)));

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.status, ScheduleStatus.overdue);
    });

    test('missed dose -> date is the past due date', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 30));
      withSchedules([
        aMedicationSchedule(
          scheduling: aDynamicIntervalStrategy(intervalDays: 5),
          startDate: start,
        )
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any))
          .thenReturn(Date.today().subtract(const Duration(days: 6)));

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, Date.today().subtract(const Duration(days: 1)));
    });

    test('taken recently -> date is lastTaken + interval', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 30));
      withSchedules([
        aMedicationSchedule(
          scheduling: aDynamicIntervalStrategy(intervalDays: 5),
          startDate: start,
        )
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any))
          .thenReturn(Date.today());

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, Date.today().add(const Duration(days: 5)));
    });

    test('never taken, startDate in the past -> date is the startDate', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 1));
      withSchedules([
        aMedicationSchedule(
          scheduling: aDynamicIntervalStrategy(intervalDays: 4),
          startDate: start,
        )
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any)).thenReturn(null);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, start);
    });

    test('never taken, startDate in the future -> date is the startDate', () {
      // Arrange
      final start = Date.today().add(const Duration(days: 3));
      withSchedules([
        aMedicationSchedule(
          scheduling: aDynamicIntervalStrategy(intervalDays: 5),
          startDate: start,
        )
      ]);
      when(intakes.getLastIntakeLocalDateForSchedule(any)).thenReturn(null);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, start);
    });
  });

  group('intakeSlots - DailySchedule', () {
    test('emits one slot per intakeTime', () {
      withFixedClock(() {
        // Arrange
        withSchedules([
          aMedicationSchedule(
              scheduling: aDailyStrategy(
                  intakeTimes: const [morning, afternoon, evening]))
        ]);
        when(intakes.getIntakesForSchedulePlannedOn(any, Date.today()))
            .thenReturn(<MedicationIntake>[]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        expect(result.map((o) => o.time), [morning, afternoon, evening]);
      });
    });

    test('matched intake -> taken with intake attached', () {
      withFixedClock(() {
        // Arrange
        final morningIntake = aMedicationIntake(time: morning);
        withSchedules([
          aMedicationSchedule(
              scheduling:
                  aDailyStrategy(intakeTimes: const [morning, afternoon]),
              startDate: Date.today().subtract(const Duration(days: 14)))
        ]);
        when(intakes.getIntakesForSchedulePlannedOn(any, Date.today()))
            .thenReturn([morningIntake]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        final morningSlot = result.singleWhere((o) => o.time == morning);
        expect([morningSlot.status, morningSlot.intake],
            [ScheduleStatus.taken, morningIntake]);
      });
    });

    test("intake backdated to yesterday does not claim today's slot", () {
      withFixedClock(() {
        // Arrange
        final yesterday = Date.today().subtract(const Duration(days: 1));
        final backdated = aMedicationIntake(
          time: morning,
          scheduledDate: yesterday,
          takenDateTime: Date.today().toDateTimeAt(morning).toUtc(),
        );
        withSchedules([
          aMedicationSchedule(
              scheduling: aDailyStrategy(intakeTimes: const [morning]),
              startDate: Date.today().subtract(const Duration(days: 14)))
        ]);
        when(intakes.getIntakesForSchedulePlannedOn(any, yesterday))
            .thenReturn([backdated]);
        when(intakes.getIntakesForSchedulePlannedOn(any, Date.today()))
            .thenReturn(<MedicationIntake>[]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        final todayMorning = result.singleWhere((o) => o.time == morning);
        expect([todayMorning.date, todayMorning.status, todayMorning.intake],
            [Date.today(), ScheduleStatus.today, isNull]);
      });
    });

    test('intake with no scheduled time -> claims no slot', () {
      withFixedClock(() {
        // Arrange
        withSchedules([
          aMedicationSchedule(
              scheduling: aDailyStrategy(intakeTimes: const [morning]),
              startDate: Date.today().subtract(const Duration(days: 14)))
        ]);
        when(intakes.getIntakesForSchedulePlannedOn(any, any))
            .thenReturn([aMedicationIntake(time: null)]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        expect(result.map((o) => o.intake), everyElement(isNull));
      });
    });

    test('startDate in the future -> all slots are upcoming', () {
      withFixedClock(() {
        // Arrange
        withSchedules([
          aMedicationSchedule(
              scheduling:
                  aDailyStrategy(intakeTimes: const [morning, afternoon]),
              startDate: Date.today().add(const Duration(days: 5)))
        ]);
        when(intakes.getIntakesForSchedulePlannedOn(any, Date.today()))
            .thenReturn(<MedicationIntake>[]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        expect(
            result.map((o) => o.status), everyElement(ScheduleStatus.upcoming));
      });
    });
  });

  group('intakeSlots - DailySchedule missed slots', () {
    final today = Date(year: 2026, month: 6, day: 1);
    final yesterday = Date(year: 2026, month: 5, day: 31);

    void withDailySchedule(List<TimeOfDay> times, {Date? startDate}) {
      withSchedules([
        aMedicationSchedule(
          scheduling: aDailyStrategy(intakeTimes: times),
          startDate: startDate ?? Date(year: 2026, month: 5, day: 18),
        )
      ]);
    }

    void withTakenYesterday(TimeOfDay time) {
      when(intakes.getIntakesForSchedulePlannedOn(any, yesterday)).thenReturn(
          [aMedicationIntake(time: time, scheduledDate: yesterday)]);
    }

    Iterable<IntakeSlot> missedSlots() =>
        slotsBuilder.intakeSlots().where((s) => s.date == yesterday);

    test('untaken yesterday, before its time today -> missed slot', () {
      withFixedClock(() {
        // Arrange
        withDailySchedule(const [afternoon]);

        // Act
        final slot = missedSlots().single;

        // Assert
        expect([slot.time, slot.status, slot.intake],
            [afternoon, ScheduleStatus.overdue, isNull]);
      });
    });

    test('keeps only the times still ahead today', () {
      withFixedClock(() {
        // Arrange
        withDailySchedule(const [morning, afternoon, evening]);

        // Act
        final result = missedSlots();

        // Assert
        expect(result.map((s) => s.time), [afternoon, evening]);
      });
    });

    test('at the same time today -> no missed slot', () {
      withFixedClock(at: DateTime(2026, 6, 1, 15, 0), () {
        // Arrange
        withDailySchedule(const [afternoon]);

        // Act
        final result = missedSlots();

        // Assert
        expect(result, isEmpty);
      });
    });

    test('taken late for yesterday -> no missed slot', () {
      withFixedClock(() {
        // Arrange
        withDailySchedule(const [afternoon]);
        withTakenYesterday(afternoon);

        // Act
        final result = missedSlots();

        // Assert
        expect(result, isEmpty);
      });
    });

    test("taken late for yesterday -> today's slot stays open", () {
      withFixedClock(() {
        // Arrange
        withDailySchedule(const [afternoon]);
        withTakenYesterday(afternoon);

        // Act
        final slot =
            slotsBuilder.intakeSlots().singleWhere((s) => s.date == today);

        // Assert
        expect([slot.status, slot.intake], [ScheduleStatus.today, isNull]);
      });
    });

    final startCases = [
      (
        name: 'started yesterday -> missed slot',
        startDate: Date(year: 2026, month: 5, day: 31),
        expected: 1,
      ),
      (
        name: 'started today -> no missed slot',
        startDate: Date(year: 2026, month: 6, day: 1),
        expected: 0,
      ),
    ];

    for (final c in startCases) {
      test(c.name, () {
        withFixedClock(() {
          // Arrange
          withDailySchedule(const [afternoon], startDate: c.startDate);

          // Act
          final result = missedSlots();

          // Assert
          expect(result, hasLength(c.expected));
        });
      });
    }

    final beforeDayStartCases = [
      (
        name: '02:00, at 01:00 the next calendar day -> missed slot',
        at: DateTime(2026, 6, 2, 1, 0),
        expected: 1,
      ),
      (
        name: '02:00, at 03:00 the next calendar day -> no missed slot',
        at: DateTime(2026, 6, 2, 3, 0),
        expected: 0,
      ),
    ];

    for (final c in beforeDayStartCases) {
      test(c.name, () {
        withFixedClock(at: c.at, () {
          // Arrange
          withDailySchedule(const [TimeOfDay(hour: 2, minute: 0)]);

          // Act
          final result = missedSlots();

          // Assert
          expect(result, hasLength(c.expected));
        });
      });
    }
  });

  group('intakeSlots - WeeklySchedule', () {
    test('returns exactly one slot', () {
      // Arrange
      withFixedClock(() {
        // Arrange
        withSchedules([aMedicationSchedule(scheduling: aWeeklyStrategy())]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        expect(result, hasLength(1));
      });
    });

    test('scheduled today, taken today -> taken with last intake attached', () {
      withFixedClock(() {
        // Arrange
        final start = Date.today().subtract(const Duration(days: 14));
        final intake = aMedicationIntake();
        withSchedules([
          aMedicationSchedule(
              scheduling: aWeeklyStrategy(daysOfWeek: const [1]),
              startDate: start)
        ]);
        when(intakes.getLastIntakeLocalDateForSchedule(any))
            .thenReturn(Date.today());
        when(intakes.getLastTakenIntakeForSchedule(any)).thenReturn(intake);

        // Act
        final slot = slotsBuilder.intakeSlots().single;

        // Assert
        expect([slot.status, slot.intake], [ScheduleStatus.taken, intake]);
      });
    });

    test('not scheduled today, never taken on a past scheduled day -> overdue',
        () {
      withFixedClock(() {
        // Arrange
        final start = Date.today().subtract(const Duration(days: 14));
        withSchedules([
          aMedicationSchedule(
              scheduling: aWeeklyStrategy(daysOfWeek: const [5]),
              startDate: start)
        ]);
        // Act
        final slot = slotsBuilder.intakeSlots().single;

        // Assert
        expect(slot.status, ScheduleStatus.overdue);
      });
    });
  });

  group('intakeSlots - MonthlySchedule', () {
    test('returns exactly one slot', () {
      withFixedClock(() {
        // Arrange
        final s = aMedicationSchedule(scheduling: aMonthlyStrategy());
        withSchedules([s]);

        // Act
        final result = slotsBuilder.intakeSlots();

        // Assert
        expect(result, hasLength(1));
      });
    });

    test('scheduled today, taken today -> taken with last intake attached', () {
      withFixedClock(at: DateTime(2026, 6, 21, 12, 0), () {
        // Arrange
        final start = Date(year: 2026, month: 4, day: 21);
        final intake = aMedicationIntake();
        withSchedules([
          aMedicationSchedule(
              scheduling: aMonthlyStrategy(dayOfMonth: 21), startDate: start)
        ]);
        when(intakes.getLastIntakeLocalDateForSchedule(any))
            .thenReturn(Date.today());
        when(intakes.getLastTakenIntakeForSchedule(any)).thenReturn(intake);

        // Act
        final slot = slotsBuilder.intakeSlots().single;

        // Assert
        expect([slot.status, slot.intake], [ScheduleStatus.taken, intake]);
      });
    });
  });

  group('intakeSlots - AsNeededSchedule', () {
    test('status is asNeeded', () {
      // Arrange
      withSchedules([aMedicationSchedule(scheduling: anAsNeededStrategy())]);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.status, ScheduleStatus.asNeeded);
    });

    test('not started yet -> status upcoming', () {
      // Arrange
      final start = Date.today().add(const Duration(days: 5));
      withSchedules([
        aMedicationSchedule(scheduling: anAsNeededStrategy(), startDate: start)
      ]);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.status, ScheduleStatus.upcoming);
    });

    test('startDate in the past -> date is today', () {
      // Arrange
      final start = Date.today().subtract(const Duration(days: 10));
      withSchedules([
        aMedicationSchedule(scheduling: anAsNeededStrategy(), startDate: start)
      ]);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, Date.today());
    });

    test('startDate in the future -> date is the startDate', () {
      // Arrange
      final start = Date.today().add(const Duration(days: 5));
      withSchedules([
        aMedicationSchedule(scheduling: anAsNeededStrategy(), startDate: start)
      ]);

      // Act
      final slot = slotsBuilder.intakeSlots().single;

      // Assert
      expect(slot.date, start);
    });
  });
}
