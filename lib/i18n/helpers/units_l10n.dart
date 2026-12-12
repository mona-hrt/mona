// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/units.dart';
import 'package:mona/i18n/translations.g.dart';

extension EstradiolUnitL10n on EstradiolUnit {
  String get localizedName {
    switch (this) {
      case EstradiolUnit.pg_mL:
        return t.unitPgPerMl;
      case EstradiolUnit.pmol_L:
        return t.unitPmolPerL;
      case EstradiolUnit.ng_L:
        return t.unitNgPerL;
      case EstradiolUnit.nmol_L:
        return t.unitNmolPerL;
    }
  }
}

extension TestosteroneUnitL10n on TestosteroneUnit {
  String get localizedName {
    switch (this) {
      case TestosteroneUnit.ng_dL:
        return t.unitNgPerDl;
      case TestosteroneUnit.nmol_L:
        return t.unitNmolPerL;
      case TestosteroneUnit.ng_mL:
        return t.unitNgPerMl;
      case TestosteroneUnit.ug_L:
        return t.unitMicrogramPerL;
    }
  }
}

extension UnitL10n on Unit {
  String get localizedName {
    final unit = this;
    if (unit is EstradiolUnit) return unit.localizedName;
    if (unit is TestosteroneUnit) return unit.localizedName;
    return name;
  }
}

extension ValueComparisonL10n on ValueComparison {
  String get localizedName {
    switch (this) {
      case ValueComparison.equal:
        return t.valueComparisonEqual;
      case ValueComparison.below:
        return t.valueComparisonBelow;
      case ValueComparison.above:
        return t.valueComparisonAbove;
    }
  }
}
