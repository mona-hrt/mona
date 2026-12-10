// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Lesley Caramella "vani11agirl"
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/date.dart';
import 'package:mona/services/db/upgrade/db_upgrade.dart';
import 'package:mona/util/timezone_location.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:timezone/timezone.dart' as tz;

class DbUpgradeV26 implements DbUpgrade {
  @override
  Future<void> upgrade(Database db, int oldVersion, int newVersion) async {
    await _addScheduledDateToMedicationIntakes(db);
  }

  Future<void> _addScheduledDateToMedicationIntakes(Database db) async {
    await db.execute('''
      CREATE TABLE medication_intakes_new(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        scheduledDate TEXT,
        scheduledTime TEXT,
        takenDateTime TEXT,
        takenTimeZone TEXT,
        takenDose TEXT NOT NULL,
        wastedAmount TEXT,
        deadSpace TEXT,
        scheduleId INTEGER,
        molecule TEXT NOT NULL,
        administrationRoute TEXT NOT NULL,
        ester TEXT,
        medicationSupplyItemId INTEGER,
        consumableSupplyItemIds TEXT NOT NULL,
        notes TEXT,
        placements TEXT NOT NULL,
        dosingBasis TEXT NOT NULL,
        injectionType TEXT,
        FOREIGN KEY (medicationSupplyItemId) REFERENCES supply_items(id) ON DELETE SET NULL,
        FOREIGN KEY (scheduleId) REFERENCES medication_schedules(id) ON DELETE SET NULL
      );
      ''');

    await db.execute('''
      INSERT INTO medication_intakes_new (
        id, scheduledDate, scheduledTime, takenDateTime, takenTimeZone, takenDose,
        wastedAmount, deadSpace, scheduleId, molecule, administrationRoute,
        ester, medicationSupplyItemId, consumableSupplyItemIds, notes,
        placements, dosingBasis, injectionType
      )
      SELECT
        id, NULL, scheduledTime, takenDateTime, takenTimeZone, takenDose,
        wastedAmount, deadSpace, scheduleId, molecule, administrationRoute,
        ester, medicationSupplyItemId, consumableSupplyItemIds, notes,
        placements, dosingBasis, injectionType
      FROM medication_intakes
      ''');

    await db.execute('DROP TABLE medication_intakes');
    await db.execute(
      'ALTER TABLE medication_intakes_new RENAME TO medication_intakes',
    );

    final rows = await db.query(
      'medication_intakes',
      columns: ['id', 'scheduledTime', 'takenDateTime', 'takenTimeZone'],
    );

    for (final row in rows) {
      final scheduledTime = row['scheduledTime'] as String?;
      final takenDateTime = row['takenDateTime'] as String?;
      final takenTimeZone = row['takenTimeZone'] as String? ?? 'Etc/UTC';

      if (scheduledTime == null || takenDateTime == null) continue;

      await db.update(
        'medication_intakes',
        {
          'scheduledDate': tz.TZDateTime.from(DateTime.parse(takenDateTime),
                  timeZoneLocation(takenTimeZone))
              .toDate
              .toString(),
        },
        where: 'id = ?',
        whereArgs: [row['id']],
      );
    }
  }
}
