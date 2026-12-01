// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/dead_space_choice.dart';
import 'package:mona/ui/widgets/dead_space_picker.dart';

Decimal d(int v) => Decimal.fromInt(v);

void main() {
  final fixedNeedleSyringe = [
    Syringe(name: 's', amount: 1, syringeType: SyringeType.fixedNeedle),
  ];
  final custom40 = DeadSpaceSelection(
    choice: DeadSpaceChoice.custom,
    value: d(40),
  );

  group('DeadSpaceSelection.pick', () {
    final cases = <(
      String,
      DeadSpaceChoice,
      List<ConsumableSupplyItem>,
      Decimal?,
      Decimal?,
    )>[
      (
        'deduced takes the item value',
        DeadSpaceChoice.deduced,
        fixedNeedleSyringe,
        null,
        d(3),
      ),
      (
        'deduced has no value without items',
        DeadSpaceChoice.deduced,
        [],
        null,
        null,
      ),
      (
        'custom takes the custom value',
        DeadSpaceChoice.custom,
        [],
        d(40),
        d(40),
      ),
      (
        'a preset takes its preset value',
        DeadSpaceChoice.standard,
        fixedNeedleSyringe,
        null,
        d(92),
      ),
      (
        'none has no value',
        DeadSpaceChoice.none,
        fixedNeedleSyringe,
        d(40),
        null,
      ),
    ];

    for (final (name, choice, consumables, customValue, expected) in cases) {
      test(name, () {
        // Act
        final result = DeadSpaceSelection.pick(
          choice,
          consumables: consumables,
          customValue: customValue,
        );

        // Assert
        expect(result.value, expected);
      });
    }
  });

  group('DeadSpaceSelection.updateWithConsumables', () {
    final deduced92 = DeadSpaceSelection(
      choice: DeadSpaceChoice.deduced,
      value: d(92),
    );

    final cases = <(
      String,
      DeadSpaceSelection,
      List<ConsumableSupplyItem>,
      Decimal?,
    )>[
      ('deduced follows the items', deduced92, fixedNeedleSyringe, d(3)),
      ('deduced has no value without items', deduced92, [], null),
      ('custom ignores the items', custom40, fixedNeedleSyringe, d(40)),
      (
        'none ignores the items',
        const DeadSpaceSelection(),
        fixedNeedleSyringe,
        null,
      ),
    ];

    for (final (name, selection, consumables, expected) in cases) {
      test(name, () {
        // Act
        final result = selection.updateWithConsumables(consumables);

        // Assert
        expect(result.value, expected);
      });
    }
  });
}
