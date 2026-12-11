// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/services/db/upgrade/db_upgrade.dart';
import 'package:sqflite/sqlite_api.dart';

class DbUpgradeV27 implements DbUpgrade {
  @override
  Future<void> upgrade(Database db, int oldVersion, int newVersion) async {
    await db.execute('''
      CREATE TABLE medication_intakes_new(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        scheduledDate TEXT,
        scheduledTime TEXT,
        takenDateTime TEXT NOT NULL,
        takenTimeZone TEXT NOT NULL,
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
        id, scheduledDate, scheduledTime, takenDateTime,
        COALESCE(takenTimeZone, 'Etc/UTC'), takenDose,
        wastedAmount, deadSpace, scheduleId, molecule, administrationRoute,
        ester, medicationSupplyItemId, consumableSupplyItemIds, notes,
        placements, dosingBasis, injectionType
      FROM medication_intakes
      WHERE takenDateTime IS NOT NULL
      ''');

    await db.execute('DROP TABLE medication_intakes');
    await db.execute(
      'ALTER TABLE medication_intakes_new RENAME TO medication_intakes',
    );
  }
}
