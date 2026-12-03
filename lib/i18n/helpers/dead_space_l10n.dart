// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/dead_space.dart';
import 'package:mona/i18n/translations.g.dart';

extension DeadSpacePresetL10n on DeadSpacePreset {
  String get localizedName => switch (this) {
        DeadSpacePreset.standard => t.deadSpaceStandard,
        DeadSpacePreset.lowDeadSpaceSyringe => t.deadSpaceLowDeadSpaceSyringe,
        DeadSpacePreset.lowDeadSpaceNeedle => t.deadSpaceLowDeadSpaceNeedle,
        DeadSpacePreset.fixedNeedle => t.deadSpaceFixedNeedle,
      };
}

extension DeadSpaceL10n on DeadSpace {
  String get localizedName => switch (this) {
        PresetDeadSpace(:final preset) => preset.localizedName,
        CustomDeadSpace() => t.deadSpaceCustom,
      };
}
