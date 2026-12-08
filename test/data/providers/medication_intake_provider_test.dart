// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: victorlecampagnard
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import '../../fixtures.dart';
import '../../util/test_clock.dart';
import 'generic_repository_mock.dart';

void main() {
  late MedicationIntakeProvider provider;
  late GenericRepositoryMock<MedicationIntake> repo;

  setUpAll(() {
    tz.initializeTimeZones();
  });

  setUp(() {
    repo = GenericRepositoryMock<MedicationIntake>();
    provider = MedicationIntakeProvider(repository: repo);
  });

  group('MedicationIntakeProvider Tests', () {
    test('initialization loads intakes', () async {
      repo.insert(aMedicationIntake(id: 1));
      repo.insert(aMedicationIntake(id: 2));
      await provider.fetchIntakes();
      expect(provider.intakes.length, repo.items.length);
    });

    test('add inserts a new item', () async {
      // Arrange
      final newDose = Decimal.parse('2.5');

      // Act
      await provider.add(aMedicationIntake(
        id: 100,
        dose: newDose,
        takenDateTime: DateTime.utc(2025, 9, 13, 8, 10),
      ));

      // Assert
      expect(
        provider.intakes.any((i) => i.takenDose == newDose),
        true,
      );
    });

    test('updateIntake updates an existing item', () async {
      // Arrange
      repo.insert(aMedicationIntake(id: 1));
      final intakeToUpdate = repo.items.first;
      final updatedIntake = aMedicationIntake(
        id: intakeToUpdate.id,
        dose: Decimal.parse('99.9'),
        takenDateTime: intakeToUpdate.takenDateTime,
      );

      // Act
      await provider.updateIntake(updatedIntake);

      // Assert
      final fetchedIntake =
          provider.intakes.firstWhere((i) => i.id == intakeToUpdate.id);
      expect(fetchedIntake.takenDose, Decimal.parse('99.9'));
    });

    test('deleteIntakeFromId removes the item', () async {
      // Arrange
      repo.insert(aMedicationIntake(id: 1));
      repo.insert(aMedicationIntake(id: 2));

      // Act
      await provider.deleteIntakeFromId(1);

      // Assert
      expect(
        [provider.intakes.length, provider.intakes.first.id],
        [1, 2],
      );
    });

    test('deleteIntake removes the item by object', () async {
      // Arrange
      repo.insert(aMedicationIntake(id: 1));
      repo.insert(aMedicationIntake(id: 2));
      final intakeToDelete = repo.items.first;

      // Act
      await provider.deleteIntake(intakeToDelete);

      // Assert
      expect(
        [provider.intakes.length, provider.intakes.first.id],
        [1, 2],
      );
    });

    test('takenIntakes and notTakenIntakes return correct subsets', () async {
      repo.insert(aMedicationIntake(id: 1));
      repo.insert(aMedicationIntake(id: 2, taken: false));
      await provider.fetchIntakes();
      expect(
        [provider.takenIntakes, provider.notTakenIntakes],
        [
          repo.items.where((i) => i.isTaken).toList(),
          repo.items.where((i) => !i.isTaken).toList()
        ],
      );
    });

    test('takenIntakesSortedDesc returns taken intakes sorted descending',
        () async {
      await provider.fetchIntakes();
      provider.add(aMedicationIntake(
          id: 100, takenDateTime: DateTime.utc(2025, 9, 14, 8, 10)));
      provider.add(aMedicationIntake(id: 101, taken: false));
      provider.add(aMedicationIntake(
          id: 102, takenDateTime: DateTime.utc(2025, 9, 16, 8, 10)));

      final sorted = provider.takenIntakesSortedDesc;

      expect(
        sorted.asMap().entries.every((entry) {
          final i = entry.key;
          final intake = entry.value;
          if (!intake.isTaken) return false;
          if (i < sorted.length - 1) {
            final next = sorted[i + 1];
            if (intake.takenDateTime!.isBefore(next.takenDateTime!)) {
              return false;
            }
          }
          return true;
        }),
        true,
      );

      provider.deleteIntakeFromId(100);
      provider.deleteIntakeFromId(101);
      provider.deleteIntakeFromId(102);
    });

    group('getTakenIntakesForSchedule', () {
      test('returns only taken intakes for the given schedule', () async {
        repo.insert(aMedicationIntake(scheduleId: 100));
        repo.insert(aMedicationIntake(scheduleId: 200));
        await provider.fetchIntakes();

        expect(provider.getTakenIntakesDescForSchedule(100).length, 1);
      });

      test('returns empty list if no taken intakes for schedule', () async {
        repo.insert(aMedicationIntake(scheduleId: 42));
        await provider.fetchIntakes();

        expect(provider.getTakenIntakesDescForSchedule(3), isEmpty);
      });
    });

    group('getLastIntakeDateFromList', () {
      test('returns null if the list is empty', () {
        final result = provider.getLastIntakeLocalDateFromList([]);
        expect(result, isNull);
      });

      test('returns the only takenDateTime if list has one intake', () {
        final intake =
            aMedicationIntake(takenDateTime: DateTime.utc(2025, 9, 12, 8, 15));

        final result = provider.getLastIntakeLocalDateFromList([intake]);
        expect(result, intake.takenLocalDate);
      });

      test('returns the latest takenDateTime if list has multiple intakes', () {
        final intake1 =
            aMedicationIntake(takenDateTime: DateTime.utc(2025, 9, 12, 8, 15));

        final intake2 =
            aMedicationIntake(takenDateTime: DateTime.utc(2025, 9, 12, 20, 10));

        final intake3 =
            aMedicationIntake(takenDateTime: DateTime.utc(2025, 9, 13, 8, 5));

        final result = provider
            .getLastIntakeLocalDateFromList([intake1, intake2, intake3]);
        expect(result, intake3.takenLocalDate);
      });

      test('handles intakes with same takenDateTime correctly', () {
        final dt = DateTime.utc(2025, 9, 12, 8, 0);
        final intake1 = aMedicationIntake(takenDateTime: dt);

        final intake2 = aMedicationIntake(takenDateTime: dt);

        final result =
            provider.getLastIntakeLocalDateFromList([intake1, intake2]);
        expect(result, intake1.takenLocalDate);
      });
    });

    group('getTakenIntakesForScheduleOn', () {
      test('returns only taken intakes for the given schedule on given date',
          () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        repo.insert(aMedicationIntake(
            id: 101,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 20, 30)));
        repo.insert(aMedicationIntake(
            id: 102,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 14, 8, 15)));
        repo.insert(aMedicationIntake(
            id: 103,
            scheduleId: 99,
            takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        await provider.fetchIntakes();
        final targetDate = Date(year: 2025, month: 9, day: 13);

        // Act
        final result = provider.getTakenIntakesForScheduleOn(42, targetDate);

        // Assert
        expect(result.map((i) => i.id).toList(), [101, 100]);
      });

      test('returns empty list when no intakes match the date', () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        await provider.fetchIntakes();
        final otherDate = Date(year: 2025, month: 9, day: 14);

        // Act
        final result = provider.getTakenIntakesForScheduleOn(42, otherDate);

        // Assert
        expect(result, isEmpty);
      });

      test('returns empty list when no intakes match the schedule', () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        await provider.fetchIntakes();
        final targetDate = Date(year: 2025, month: 9, day: 13);

        // Act
        final result = provider.getTakenIntakesForScheduleOn(999, targetDate);

        // Assert
        expect(result, isEmpty);
      });
    });

    group('getLastTakenIntakeForSchedule', () {
      test('returns null when no taken intakes exist for schedule', () async {
        // Arrange
        repo.insert(aMedicationIntake(scheduleId: 42));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenIntakeForSchedule(999);

        // Assert
        expect(result, isNull);
      });

      test('returns the only intake when schedule has a single taken intake',
          () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenIntakeForSchedule(42);

        // Assert
        expect(result?.id, 100);
      });

      test('returns the latest taken intake among multiple for the schedule',
          () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 12, 8, 15)));
        repo.insert(aMedicationIntake(
            id: 101,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 14, 20, 30)));
        repo.insert(aMedicationIntake(
            id: 102,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 13, 9, 0)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenIntakeForSchedule(42);

        // Assert
        expect(result?.id, 101);
      });

      test('ignores intakes belonging to other schedules', () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100,
            scheduleId: 42,
            takenDateTime: DateTime.utc(2025, 9, 12, 8, 15)));
        repo.insert(aMedicationIntake(
            id: 200,
            scheduleId: 99,
            takenDateTime: DateTime.utc(2025, 9, 20, 20, 30)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenIntakeForSchedule(42);

        // Assert
        expect(result?.id, 100);
      });
    });

    group('getLastTakenInjectionIntake', () {
      test('returns null when no taken intakes exist', () async {
        // Arrange
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenInjectionIntake();

        // Assert
        expect(result, isNull);
      });

      test('returns null when no injection intakes exist', () async {
        // Arrange
        repo.insert(aMedicationIntake());
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenInjectionIntake();

        // Assert
        expect(result, isNull);
      });

      test('returns the only injection intake', () async {
        // Arrange
        repo.insert(anInjection(
            id: 100, takenDateTime: DateTime.utc(2025, 9, 13, 8, 15)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenInjectionIntake();

        // Assert
        expect(result?.id, 100);
      });

      test('returns the latest injection among multiple injection intakes',
          () async {
        // Arrange
        repo.insert(anInjection(
            id: 100, takenDateTime: DateTime.utc(2025, 9, 12, 8, 15)));
        repo.insert(anInjection(
            id: 101, takenDateTime: DateTime.utc(2025, 9, 14, 20, 30)));
        repo.insert(anInjection(
            id: 102, takenDateTime: DateTime.utc(2025, 9, 13, 9, 0)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenInjectionIntake();

        // Assert
        expect(result?.id, 101);
      });

      test('ignores non-injection intakes even if they are more recent',
          () async {
        // Arrange
        repo.insert(anInjection(
            id: 100, takenDateTime: DateTime.utc(2025, 9, 12, 8, 15)));
        repo.insert(aMedicationIntake(
            id: 200, takenDateTime: DateTime.utc(2025, 9, 20, 8, 15)));
        await provider.fetchIntakes();

        // Act
        final result = provider.getLastTakenInjectionIntake();

        // Assert
        expect(result?.id, 100);
      });
    });

    group('firstTakenLocalDate', () {
      test('returns null when there are no taken intakes', () async {
        // Arrange
        repo.insert(aMedicationIntake(taken: false));
        await provider.fetchIntakes();

        // Act
        final result = provider.firstTakenLocalDate;

        // Assert
        expect(result, isNull);
      });

      test('returns the local date of the earliest taken intake', () async {
        // Arrange
        repo.insert(aMedicationIntake(
            id: 100, takenDateTime: DateTime.utc(2025, 1, 5, 8, 0)));
        repo.insert(aMedicationIntake(
            id: 101, takenDateTime: DateTime.utc(2025, 3, 20, 8, 0)));
        await provider.fetchIntakes();

        // Act
        final result = provider.firstTakenLocalDate;

        // Assert
        expect(result, Date(year: 2025, month: 1, day: 5));
      });
    });

    group('moveTodaysScheduledTimes', () {
      const eight = TimeOfDay(hour: 8, minute: 0);
      const twentyToEight = TimeOfDay(hour: 7, minute: 40);
      const two = TimeOfDay(hour: 14, minute: 0);

      MedicationIntake takenToday(int id, TimeOfDay? time,
              {int scheduleId = 1}) =>
          aMedicationIntake(
            id: id,
            scheduleId: scheduleId,
            time: time,
            takenDateTime: testNow.toUtc(),
          );

      Future<Map<int, TimeOfDay?>> move(
        List<MedicationIntake> intakes,
        Map<TimeOfDay, TimeOfDay> moves,
      ) =>
          withFixedClockAsync(() async {
            for (final intake in intakes) {
              await repo.insert(intake);
            }
            await provider.fetchIntakes();

            await provider.moveTodaysScheduledTimes(1, moves);

            return {for (final i in provider.intakes) i.id: i.scheduledTime};
          });

      test('moves the intake of a moved time and leaves the others', () async {
        final result = await move(
          [takenToday(1, eight), takenToday(2, two)],
          {eight: twentyToEight},
        );

        expect(result, {1: twentyToEight, 2: two});
      });

      test('swapped times are applied at once', () async {
        final result = await move(
          [takenToday(1, eight), takenToday(2, two)],
          {eight: two, two: eight},
        );

        expect(result, {1: two, 2: eight});
      });

      test('detaches the intake of a removed time that another dose took over',
          () async {
        // 14:00 was removed, then 8:00 was moved to 14:00.
        final result = await move([takenToday(2, two)], {eight: two});

        expect(result, {2: null});
      });

      test('leaves intakes of other schedules and other days', () async {
        final yesterday = aMedicationIntake(
          id: 2,
          scheduleId: 1,
          time: eight,
          takenDateTime: testNow.subtract(const Duration(days: 1)).toUtc(),
        );

        final result = await move(
          [takenToday(1, eight, scheduleId: 9), yesterday],
          {eight: twentyToEight},
        );

        expect(result, {1: eight, 2: eight});
      });

      test('does not notify listeners when nothing matches', () async {
        await provider.fetchIntakes();
        var notifications = 0;
        provider.addListener(() => notifications++);

        await provider.moveTodaysScheduledTimes(1, {eight: twentyToEight});

        expect(notifications, 0);
      });
    });
  });
}
