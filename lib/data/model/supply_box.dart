// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:mona/data/model/custom_mappers.dart';

part 'supply_box.mapper.dart';

@MappableClass(
  includeCustomMappers: [DecimalStringMapper()],
  generateMethods: GenerateMethods.all,
)
class SupplyBox with SupplyBoxMappable {
  final Decimal total;
  final Decimal used;

  SupplyBox({
    required this.total,
    Decimal? used,
  }) : used = used ?? Decimal.zero;

  Decimal get remaining => total - used;
}

extension SupplyBoxTotals on List<SupplyBox> {
  Decimal get total => fold(Decimal.zero, (sum, box) => sum + box.total);

  Decimal get used => fold(Decimal.zero, (sum, box) => sum + box.used);

  Decimal get remaining =>
      fold(Decimal.zero, (sum, box) => sum + box.remaining);
}
