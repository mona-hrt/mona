// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/units.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/extensions/estradiol_unit_precision.dart';
import 'package:mona/ui/extensions/testosterone_unit_precision.dart';

typedef LevelUnit = ({
  String name,
  int decimals,
  double Function(double level) fromModel,
});

LevelUnit levelUnit(Hormone hormone, PreferencesService preferences) {
  switch (hormone) {
    case Hormone.estradiol:
      final unit = preferences.estradiolUnit;
      return (
        name: unit.localizedName,
        decimals: unit.decimalsToDisplay,
        fromModel: (level) => EstradiolUnit.pg_mL
            .convert(Decimal.parse('$level'), unit)
            .toDouble(),
      );
    case Hormone.testosterone:
      final unit = preferences.testosteroneUnit;
      return (
        name: unit.localizedName,
        decimals: unit.decimalsToDisplay,
        fromModel: (level) => TestosteroneUnit.ng_dL
            .convert(Decimal.parse('$level'), unit)
            .toDouble(),
      );
  }
}
