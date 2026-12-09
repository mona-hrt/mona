// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/services/db/upgrade/db_upgrade.dart';
import 'package:sqflite/sqlite_api.dart';

class DbUpgradeV26 implements DbUpgrade {
  @override
  Future<void> upgrade(Database db, int oldVersion, int newVersion) async {
    await db.execute('''
      CREATE TABLE supply_items_new(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        name TEXT NOT NULL,
        boxes TEXT NOT NULL,
        dosePerUnit TEXT,
        molecule TEXT,
        administrationRoute TEXT,
        ester TEXT,
        otherSupplyType TEXT,
        deliveryForm TEXT,
        dosingBasis TEXT,
        syringeType TEXT,
        needleType TEXT
      );
      ''');

    await db.execute('''
      INSERT INTO supply_items_new (
        id, type, name, boxes, dosePerUnit, molecule, administrationRoute,
        ester, otherSupplyType, deliveryForm, dosingBasis, syringeType,
        needleType
      )
      SELECT
        id, type, name,
        CASE type
          WHEN 'medication' THEN
            '[{"total":"' || COALESCE(totalDose, '0') ||
            '","used":"' || COALESCE(usedDose, '0') || '"}]'
          ELSE
            '[{"total":"' || COALESCE(amount, 0) || '","used":"0"}]'
        END,
        dosePerUnit, molecule, administrationRoute,
        ester, otherSupplyType, deliveryForm, dosingBasis, syringeType,
        needleType
      FROM supply_items
      ''');

    await db.execute('DROP TABLE supply_items');
    await db.execute('ALTER TABLE supply_items_new RENAME TO supply_items');
  }
}
