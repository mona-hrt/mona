// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/services/db/upgrade/db_upgrade.dart';
import 'package:sqflite/sqlite_api.dart';

class DbUpgradeV25 implements DbUpgrade {
  @override
  Future<void> upgrade(Database db, int oldVersion, int newVersion) async {
    await db.execute('''
      ALTER TABLE medication_intakes
      ADD COLUMN deadSpaceChoice TEXT NOT NULL DEFAULT 'none'
    ''');

    await db.execute('''
      UPDATE medication_intakes
      SET deadSpaceChoice = 'custom'
      WHERE CAST(deadSpace AS REAL) > 0
    ''');
  }
}
