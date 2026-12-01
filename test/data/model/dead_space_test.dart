// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/dead_space.dart';

void main() {
  group('DeadSpacePreset.of', () {
    final cases = <(SyringeType?, NeedleType?, DeadSpacePreset?)>[
      (SyringeType.standard, NeedleType.standard, DeadSpacePreset.standard),
      (
        SyringeType.lowDeadSpace,
        NeedleType.standard,
        DeadSpacePreset.lowDeadSpaceSyringe,
      ),
      (
        SyringeType.standard,
        NeedleType.lowDeadSpace,
        DeadSpacePreset.lowDeadSpaceNeedle,
      ),
      (
        SyringeType.lowDeadSpace,
        NeedleType.lowDeadSpace,
        DeadSpacePreset.lowDeadSpaceNeedle,
      ),
      (SyringeType.fixedNeedle, null, DeadSpacePreset.fixedNeedle),
      (
        SyringeType.fixedNeedle,
        NeedleType.standard,
        DeadSpacePreset.fixedNeedle
      ),
      (SyringeType.standard, null, null),
      (null, NeedleType.lowDeadSpace, null),
    ];

    for (final (syringeType, needleType, expected) in cases) {
      test('$syringeType syringe with $needleType needle gives $expected', () {
        // Arrange

        // Act
        final result = DeadSpacePreset.of(syringeType, needleType);

        // Assert
        expect(result, expected);
      });
    }
  });
}
