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
