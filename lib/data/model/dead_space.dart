// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/custom_mappers.dart';

part 'dead_space.mapper.dart';

@MappableEnum()
enum DeadSpacePreset {
  standard(92),
  lowDeadSpaceSyringe(59),
  lowDeadSpaceNeedle(17),
  fixedNeedle(3);

  const DeadSpacePreset(this._microliters);

  final int _microliters;

  Decimal get value => Decimal.fromInt(_microliters); // μL

  static DeadSpacePreset? of(
          SyringeType? syringeType, NeedleType? needleType) =>
      switch ((syringeType, needleType)) {
        (SyringeType.standard, NeedleType.standard) => standard,
        (SyringeType.lowDeadSpace, NeedleType.standard) => lowDeadSpaceSyringe,
        (
          SyringeType.standard || SyringeType.lowDeadSpace,
          NeedleType.lowDeadSpace,
        ) =>
          lowDeadSpaceNeedle,
        (SyringeType.fixedNeedle, _) => fixedNeedle,
        _ => null,
      };
}

@MappableClass(
  discriminatorKey: 'type',
  includeSubClasses: [PresetDeadSpace, CustomDeadSpace],
)
sealed class DeadSpace with DeadSpaceMappable {
  const DeadSpace();

  Decimal get value; // μL
}

@MappableClass(discriminatorValue: 'preset')
class PresetDeadSpace extends DeadSpace with PresetDeadSpaceMappable {
  final DeadSpacePreset preset;

  const PresetDeadSpace(this.preset);

  @override
  Decimal get value => preset.value;
}

@MappableClass(
  discriminatorValue: 'custom',
  includeCustomMappers: [DecimalStringMapper()],
)
class CustomDeadSpace extends DeadSpace with CustomDeadSpaceMappable {
  @override
  final Decimal value;

  const CustomDeadSpace(this.value);
}
