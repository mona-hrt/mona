// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:fake_async/fake_async.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/providers/intake_time_provider.dart';

import '../../fixtures.dart';
import '../../mocks/mocks.mocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockMedicationScheduleProvider schedules;

  setUp(() {
    schedules = MockMedicationScheduleProvider();
    when(schedules.addListener(any)).thenReturn(null);
    when(schedules.removeListener(any)).thenReturn(null);
  });

  void withStrategies(List<SchedulingStrategy> strategies) {
    when(schedules.schedules).thenReturn([
      for (final strategy in strategies)
        aMedicationSchedule(scheduling: strategy),
    ]);
  }

  void run(void Function(FakeAsync async) body) =>
      fakeAsync(body, initialTime: DateTime(2026, 6, 1, 12, 0));

  group('timer', () {
    final cases = [
      (
        name: 'does not notify before the next time today',
        strategies: [
          aDailyStrategy(intakeTimes: const [afternoon])
        ],
        elapse: const Duration(hours: 3),
        expected: 0,
      ),
      (
        name: 'notifies at the next time today',
        strategies: [
          aDailyStrategy(intakeTimes: const [afternoon])
        ],
        elapse: const Duration(hours: 3, seconds: 1),
        expected: 1,
      ),
      (
        name: 'notifies at the next time tomorrow',
        strategies: [
          aDailyStrategy(intakeTimes: const [morning])
        ],
        elapse: const Duration(hours: 21, seconds: 1),
        expected: 1,
      ),
      (
        name: 'notifies at a time before the day start',
        strategies: [
          aDailyStrategy(intakeTimes: const [TimeOfDay(hour: 2, minute: 0)])
        ],
        elapse: const Duration(hours: 14, seconds: 1),
        expected: 1,
      ),
      (
        name: 'plans the next timer after it fires',
        strategies: [
          aDailyStrategy(intakeTimes: const [afternoon])
        ],
        elapse: const Duration(days: 1, hours: 3, seconds: 1),
        expected: 2,
      ),
      (
        name: 'does not notify without a daily schedule',
        strategies: <SchedulingStrategy>[anIntervalStrategy()],
        elapse: const Duration(days: 2),
        expected: 0,
      ),
      (
        name: 'notifies at the earliest time of all daily schedules',
        strategies: [
          aDailyStrategy(intakeTimes: const [evening]),
          aDailyStrategy(intakeTimes: const [afternoon]),
        ],
        elapse: const Duration(hours: 3, seconds: 1),
        expected: 1,
      ),
    ];

    for (final c in cases) {
      test(c.name, () {
        run((async) {
          // Arrange
          withStrategies(c.strategies);
          final provider = IntakeTimeProvider(schedules);
          var notifications = 0;
          provider.addListener(() => notifications++);

          // Act
          async.elapse(c.elapse);

          // Assert
          expect(notifications, c.expected);
          provider.dispose();
        });
      });
    }
  });

  group('on schedule change', () {
    final cases = [
      (
        name: 'plans the timer again',
        elapse: const Duration(hours: 3, seconds: 1),
        expected: 1,
      ),
      (
        name: 'does not notify',
        elapse: Duration.zero,
        expected: 0,
      ),
    ];

    for (final c in cases) {
      test(c.name, () {
        run((async) {
          // Arrange
          withStrategies([]);
          final provider = IntakeTimeProvider(schedules);
          var notifications = 0;
          provider.addListener(() => notifications++);
          final onSchedulesChanged = verify(schedules.addListener(captureAny))
              .captured
              .single as VoidCallback;
          withStrategies([
            aDailyStrategy(intakeTimes: const [afternoon])
          ]);

          // Act
          onSchedulesChanged();
          async.elapse(c.elapse);

          // Assert
          expect(notifications, c.expected);
          provider.dispose();
        });
      });
    }
  });

  group('lifecycle', () {
    final cases = [
      (
        name: 'does not notify while paused',
        background: const Duration(hours: 4),
        resume: false,
        expected: 0,
      ),
      (
        name: 'notifies on resume when the time passed in the background',
        background: const Duration(hours: 4),
        resume: true,
        expected: 1,
      ),
      (
        name: 'does not notify on resume before the time',
        background: const Duration(hours: 1),
        resume: true,
        expected: 0,
      ),
    ];

    for (final c in cases) {
      test(c.name, () {
        run((async) {
          // Arrange
          withStrategies([
            aDailyStrategy(intakeTimes: const [afternoon])
          ]);
          final provider = IntakeTimeProvider(schedules);
          var notifications = 0;
          provider.addListener(() => notifications++);

          // Act
          provider.didChangeAppLifecycleState(AppLifecycleState.paused);
          async.elapse(c.background);
          if (c.resume) {
            provider.didChangeAppLifecycleState(AppLifecycleState.resumed);
          }

          // Assert
          expect(notifications, c.expected);
          provider.dispose();
        });
      });
    }
  });
}
