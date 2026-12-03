// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/i18n/translations.g.dart';

List<DropdownMenuItem<NeedleType?>> needleTypeDropdownMenuItems() => [
      DropdownMenuItem<NeedleType?>(
        value: null,
        child: Text(t.notSpecified),
      ),
      ...NeedleType.values.map(
        (type) => DropdownMenuItem<NeedleType?>(
          value: type,
          child: Text(switch (type) {
            NeedleType.standard => t.needleTypeStandard,
            NeedleType.lowDeadSpace => t.needleTypeLowDeadSpace,
          }),
        ),
      ),
    ];
