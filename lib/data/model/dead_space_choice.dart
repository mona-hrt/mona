// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:mona/data/model/consumable_supply_item.dart';

part 'dead_space_choice.mapper.dart';

@MappableEnum()
enum DeadSpaceChoice {
  deduced,
  none,
  standard,
  lowDeadSpaceSyringe,
  lowDeadSpaceNeedle,
  fixedNeedle,
  custom;

  Decimal? get presetValue => switch (this) {
        standard => deadSpaceOf(SyringeType.standard, NeedleType.standard),
        lowDeadSpaceSyringe =>
          deadSpaceOf(SyringeType.lowDeadSpace, NeedleType.standard),
        lowDeadSpaceNeedle =>
          deadSpaceOf(SyringeType.standard, NeedleType.lowDeadSpace),
        fixedNeedle => deadSpaceOf(SyringeType.fixedNeedle, null),
        deduced || none || custom => null,
      };
}
