// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/i18n/helpers/ester_l10n.dart';
import 'package:mona/i18n/translations.g.dart';

List<DropdownMenuItem<Ester>> esterDropdownMenuItems(Molecule? molecule) =>
    injectionEsters(molecule)
        .map(
          (ester) => DropdownMenuItem<Ester>(
            value: ester,
            child: ((molecule!.name == "testosterone") &&
                    (ester == Ester.undecylate))
                ? Text(t.undecanoate)
                : Text(ester.localizedName),
          ),
        )
        .toList();

List<Ester> injectionEsters(Molecule? molecule) {
  if (molecule == KnownMolecules.estradiol) {
    return const [
      Ester.enanthate,
      Ester.valerate,
      Ester.cypionate,
      Ester.undecylate,
      Ester.benzoate,
      Ester.cypionateSuspension,
    ];
  }
  if (molecule == KnownMolecules.testosterone) {
    return const [
      Ester.enanthate,
      Ester.cypionate,
      Ester.undecylate,
      Ester.propionate,
    ];
  }
  return const [];
}
