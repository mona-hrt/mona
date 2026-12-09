// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/supply_box.dart';

void main() {
  group('SupplyBox', () {
    test('remaining is the difference between total and used', () {
      // Arrange
      final box = SupplyBox(
        total: Decimal.fromInt(10),
        used: Decimal.fromInt(3),
      );

      // Act
      final remaining = box.remaining;

      // Assert
      expect(remaining, Decimal.fromInt(7));
    });
  });

  group('SupplyBoxTotals', () {
    final cases = <(String, List<SupplyBox>, Decimal, Decimal, Decimal)>[
      (
        'empty list',
        [],
        Decimal.zero,
        Decimal.zero,
        Decimal.zero,
      ),
      (
        'single box',
        [
          SupplyBox(total: Decimal.fromInt(10), used: Decimal.fromInt(3)),
        ],
        Decimal.fromInt(10),
        Decimal.fromInt(3),
        Decimal.fromInt(7),
      ),
      (
        'multiple boxes',
        [
          SupplyBox(total: Decimal.fromInt(10), used: Decimal.fromInt(3)),
          SupplyBox(total: Decimal.fromInt(5), used: Decimal.fromInt(2)),
          SupplyBox(total: Decimal.fromInt(8), used: Decimal.fromInt(1)),
        ],
        Decimal.fromInt(23),
        Decimal.fromInt(6),
        Decimal.fromInt(17),
      ),
    ];

    for (final (name, boxes, expectedTotal, _, _) in cases) {
      test('$name - total', () {
        // Arrange / Act
        final total = boxes.total;

        // Assert
        expect(total, expectedTotal);
      });
    }

    for (final (name, boxes, _, expectedUsed, _) in cases) {
      test('$name - used', () {
        // Arrange / Act
        final used = boxes.used;

        // Assert
        expect(used, expectedUsed);
      });
    }

    for (final (name, boxes, _, _, expectedRemaining) in cases) {
      test('$name - remaining', () {
        // Arrange / Act
        final remaining = boxes.remaining;

        // Assert
        expect(remaining, expectedRemaining);
      });
    }
  });
}
