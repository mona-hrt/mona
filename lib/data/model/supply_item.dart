// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:dart_mappable/dart_mappable.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/medication_supply_item.dart';
import 'package:mona/data/model/supply_box.dart';
import 'package:mona/util/validators.dart';

part 'supply_item.mapper.dart';

@MappableClass(
  discriminatorKey: 'type',
  includeSubClasses: [MedicationSupplyItem, ConsumableSupplyItem],
)
abstract class SupplyItem with SupplyItemMappable {
  int get id;
  String get name;
  List<SupplyBox> get boxes;

  // coverage:ignore-start
  static String? validateName(String? value) => requiredString(value);
  // coverage:ignore-end
}
