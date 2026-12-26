// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Eva Tatarka "evant" <eva@tatarka.me>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:clock/clock.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/mapping_hooks.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/util/timezone_location.dart';
import 'package:mona/util/validators.dart';
import 'package:timezone/timezone.dart' as tz;

part 'blood_test.mapper.dart';

@MappableClass(
  generateMethods: GenerateMethods.all,
)
class BloodTest with BloodTestMappable {
  final int id;
  final DateTime dateTime;
  final String timeZone;
  @MappableField(hook: JsonStringHook())
  final UnitValue<EstradiolUnit>? estradiolLevels;
  @MappableField(hook: JsonStringHook())
  final UnitValue<TestosteroneUnit>? testosteroneLevels;
  final String? notes;

  BloodTest({
    int? id,
    required this.dateTime,
    required this.timeZone,
    this.estradiolLevels,
    this.testosteroneLevels,
    this.notes,
  }) : id = id ?? clock.now().millisecondsSinceEpoch {
    if (!dateTime.isUtc) {
      throw ArgumentError('dateTime must be UTC');
    }
  }

  DateTime get localDateTime {
    final location = timeZoneLocation(timeZone);
    return tz.TZDateTime.from(dateTime, location);
  }

  Date get localDate => localDateTime.toDate;

  // coverage:ignore-start
  static String? validateDate(DateTime? value) => requiredDateTime(value);

  static String? validateLevel(String? value) => positiveDecimal(value);
  // coverage:ignore-end
}

extension BloodTestLevel on BloodTest {
  ({double value, ValueComparison comparison})? levelOf(Hormone hormone) {
    switch (hormone) {
      case Hormone.estradiol:
        final level = estradiolLevels;
        if (level == null) return null;
        return (
          value: level.inUnit(EstradiolUnit.pg_mL).toDouble(),
          comparison: level.comparison,
        );
      case Hormone.testosterone:
        final level = testosteroneLevels;
        if (level == null) return null;
        return (
          value: level.inUnit(TestosteroneUnit.ng_dL).toDouble(),
          comparison: level.comparison,
        );
    }
  }
}
