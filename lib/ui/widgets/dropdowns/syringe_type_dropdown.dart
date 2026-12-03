// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/i18n/translations.g.dart';

List<DropdownMenuItem<SyringeType?>> syringeTypeDropdownMenuItems() => [
      DropdownMenuItem<SyringeType?>(
        value: null,
        child: Text(t.notSpecified),
      ),
      ...SyringeType.values.map(
        (type) => DropdownMenuItem<SyringeType?>(
          value: type,
          child: Text(switch (type) {
            SyringeType.standard => t.syringeTypeStandard,
            SyringeType.lowDeadSpace => t.syringeTypeLowDeadSpace,
            SyringeType.fixedNeedle => t.syringeTypeFixedNeedle,
          }),
        ),
      ),
    ];
