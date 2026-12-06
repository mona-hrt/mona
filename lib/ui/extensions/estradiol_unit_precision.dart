// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/units.dart';

extension EstradiolUnitPrecision on EstradiolUnit {
  int get decimalsToDisplay => switch (this) {
        EstradiolUnit.pg_mL || EstradiolUnit.pmol_L || EstradiolUnit.ng_L => 0,
        EstradiolUnit.nmol_L => 2,
      };
}
