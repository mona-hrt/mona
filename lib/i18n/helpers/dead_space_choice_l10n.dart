// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/dead_space_choice.dart';
import 'package:mona/i18n/translations.g.dart';

extension DeadSpaceChoiceL10n on DeadSpaceChoice {
  String get localizedName => switch (this) {
        DeadSpaceChoice.deduced => t.deadSpaceDeduced,
        DeadSpaceChoice.none => t.none,
        DeadSpaceChoice.standard => t.deadSpaceStandard,
        DeadSpaceChoice.lowDeadSpaceSyringe => t.deadSpaceLowDeadSpaceSyringe,
        DeadSpaceChoice.lowDeadSpaceNeedle => t.deadSpaceLowDeadSpaceNeedle,
        DeadSpaceChoice.fixedNeedle => t.deadSpaceFixedNeedle,
        DeadSpaceChoice.custom => t.deadSpaceCustom,
      };
}
