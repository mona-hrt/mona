// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:clock/clock.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:mona/data/model/mapping_hooks.dart';
import 'package:mona/data/model/supply_box.dart';
import 'package:mona/data/model/supply_item.dart';
import 'package:mona/util/validators.dart';

part 'consumable_supply_item.mapper.dart';

@MappableEnum()
enum SyringeType {
  standard,
  lowDeadSpace,
  fixedNeedle;
}

@MappableEnum()
enum NeedleType {
  standard,
  lowDeadSpace;
}

@MappableEnum()
enum OtherSupplyType {
  wipe,
  gloves,
  bandage;
}

@MappableClass(includeSubClasses: [Syringe, Needle, OtherSupplyItem])
sealed class ConsumableSupplyItem extends SupplyItem
    with ConsumableSupplyItemMappable {
  @override
  final int id;
  @override
  final String name;
  @override
  @MappableField(hook: JsonStringHook())
  final List<SupplyBox> boxes;

  ConsumableSupplyItem({
    int? id,
    required this.name,
    required this.boxes,
  }) : id = id ?? clock.now().millisecondsSinceEpoch;

  Decimal get totalAmount => boxes.total;
  Decimal get usedAmount => boxes.used;
  Decimal get remainingAmount => boxes.remaining;

  // coverage:ignore-start
  static String? validateAmount(String? value) =>
      requiredStrictlyPositiveInt(value);
  // coverage:ignore-end
}

@MappableClass(discriminatorValue: 'syringe')
class Syringe extends ConsumableSupplyItem with SyringeMappable {
  final SyringeType? syringeType;

  Syringe({
    super.id,
    required super.name,
    required super.boxes,
    this.syringeType,
  });
}

@MappableClass(discriminatorValue: 'needle')
class Needle extends ConsumableSupplyItem with NeedleMappable {
  final NeedleType? needleType;

  Needle({
    super.id,
    required super.name,
    required super.boxes,
    this.needleType,
  });
}

@MappableClass(discriminatorValue: 'other')
class OtherSupplyItem extends ConsumableSupplyItem
    with OtherSupplyItemMappable {
  final OtherSupplyType otherSupplyType;

  OtherSupplyItem({
    super.id,
    required super.name,
    required super.boxes,
    required this.otherSupplyType,
  });
}
