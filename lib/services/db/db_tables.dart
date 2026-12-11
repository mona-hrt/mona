// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
//
// SPDX-License-Identifier: AGPL-3.0-only

const String createSupplyItemsTable = '''
    CREATE TABLE supply_items(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      type TEXT NOT NULL,
      name TEXT NOT NULL,
      totalDose TEXT,
      usedDose TEXT,
      dosePerUnit TEXT,
      molecule TEXT,
      administrationRoute TEXT,
      ester TEXT,
      amount INTEGER,
      otherSupplyType TEXT,
      deliveryForm TEXT,
      dosingBasis TEXT,
      syringeType TEXT,
      needleType TEXT
    )
    ''';

const String createMedicationIntakesTable = '''
    CREATE TABLE medication_intakes(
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
    )
    ''';

const String createMedicationSchedulesTable = '''
    CREATE TABLE medication_schedules(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      dose TEXT NOT NULL,
      startDate TEXT NOT NULL,
      molecule TEXT NOT NULL,
      administrationRoute TEXT NOT NULL,
      ester TEXT,
      scheduling TEXT NOT NULL,
      dosingBasis TEXT NOT NULL
    )
    ''';

const String createBloodTestsTable = '''
    CREATE TABLE blood_tests(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      dateTime TEXT NOT NULL,
      timeZone TEXT NOT NULL,
      estradiolLevels TEXT,
      testosteroneLevels TEXT,
      notes TEXT
    )
    ''';
