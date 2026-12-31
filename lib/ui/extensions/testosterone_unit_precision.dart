// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/units.dart';

extension TestosteroneUnitPrecision on TestosteroneUnit {
  int get decimalsToDisplay => switch (this) {
        TestosteroneUnit.ng_dL => 0,
        TestosteroneUnit.nmol_L => 1,
        TestosteroneUnit.ng_mL || TestosteroneUnit.ug_L => 2,
      };
}
