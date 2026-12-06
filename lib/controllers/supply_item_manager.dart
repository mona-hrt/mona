// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:decimal/decimal.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import '../data/model/medication_supply_item.dart';
import '../data/providers/supply_item_provider.dart';

class SupplyItemManager {
  final SupplyItemProvider _supplyItemProvider;

  SupplyItemManager(this._supplyItemProvider);

  /// Uses a portion of the amount of the [MedicationSupplyItem] and updates the database.
  Future<void> useDose(MedicationSupplyItem item, Decimal doseToUse) async {
    if (doseToUse == Decimal.zero) {
      return;
    }

    if (item.usedDose + doseToUse > item.totalDose) {
      doseToUse = item.totalDose - item.usedDose;
    }

    if (item.usedDose + doseToUse < Decimal.fromInt(0)) {
      doseToUse = -item.usedDose;
    }

    final box = item.boxes.single;

    await _supplyItemProvider.updateItem(item.copyWith(
      boxes: [box.copyWith(used: box.used + doseToUse)],
    ));
  }

  /// Uses [quantity] units of the [ConsumableSupplyItem] and updates the database.
  Future<void> use(ConsumableSupplyItem item, {int quantity = 1}) async {
    if (quantity == 0) {
      return;
    }

    Decimal decimalQuantity = Decimal.fromInt(quantity);

    if (item.usedAmount + decimalQuantity > item.totalAmount) {
      decimalQuantity = (item.totalAmount - item.usedAmount);
    }

    final box = item.boxes.single;

    await _supplyItemProvider.updateItem(item.copyWith(
      boxes: [box.copyWith(used: box.used + decimalQuantity)],
    ));
  }

  /// Puts back [quantity] units of the [ConsumableSupplyItem] and updates the database.
  Future<void> putBack(ConsumableSupplyItem item, {int quantity = 1}) async {
    Decimal decimalQuantity = Decimal.fromInt(quantity);

    if (item.usedAmount - decimalQuantity < Decimal.zero) {
      decimalQuantity = item.usedAmount;
    }

    final box = item.boxes.single;

    await _supplyItemProvider.updateItem(item.copyWith(
      boxes: [box.copyWith(used: box.used - decimalQuantity)],
    ));
  }

  /// Switch doses between two [MedicationSupplyItem]
  Future<void> switchDoses(
      MedicationSupplyItem? previousItem,
      MedicationSupplyItem? nextItem,
      Decimal previousDose,
      Decimal nextDose) async {
    bool sameItems = nextItem == previousItem;

    if (previousItem != null) {
      if (sameItems) {
        Decimal doseDifference = nextDose - previousDose;
        await useDose(previousItem, doseDifference);
      } else {
        await useDose(previousItem, -previousDose);
      }
    }

    if (nextItem != null && !sameItems) {
      await useDose(nextItem, nextDose);
    }
  }
}
