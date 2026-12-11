// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: alix "a1ix2"
// SPDX-FileContributor: minipps <contact@dospuntostr.es>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:mona/data/model/ester.dart';

class IntakeParams {
  final double f;
  final double auc;
  final double k1;
  final double k2;
  final double k3;

  const IntakeParams({
    required this.f,
    required this.auc,
    required this.k1,
    required this.k2,
    required this.k3,
  });
}

// Inferred with love exclusively for Mona
//                - alix, WHSAH Collective
const Map<Ester, IntakeParams> defaultInjectionParams = {
  Ester.enanthate: IntakeParams(
    f: 0.708,
    auc: 875.4,
    k1: 0.09441,
    k2: 3.354,
    k3: 0.4078,
  ),
  Ester.valerate: IntakeParams(
    f: 0.764,
    auc: 621.3,
    k1: 0.2230,
    k2: 17.62,
    k3: 1.305,
  ),
  Ester.benzoate: IntakeParams(
    f: 0.723,
    auc: 889.9,
    k1: 0.5220,
    k2: 521.9,
    k3: 5.223,
  ),
  Ester.cypionate: IntakeParams(
    f: 0.687,
    auc: 554.5,
    k1: 0.0880,
    k2: 17.95,
    k3: 0.7177,
  ),
  Ester.cypionateSuspension: IntakeParams(
    f: 0.687,
    auc: 852.6,
    k1: 0.0973,
    k2: 218.67,
    k3: 6.624,
  ),
  Ester.undecylate: IntakeParams(
    f: 0.618,
    auc: 385.8,
    k1: 0.02189,
    k2: 183.4,
    k3: 1.564,
  ),
};

// SPDX-SnippetBegin
// SPDX-SnippetCopyrightText: 2025 alix "a1ix2"
// SPDX-SnippetCopyrightText: 2026 minipps <contact@dospuntostr.es>
// SPDX-License-Identifier: AGPL-3.0-only AND MIT
//
// patch fits from estrannaise.js (MIT, alix), doses in µg/day
// https://github.com/WHSAH/estrannaise.js/blob/main/src/modeldata.js
// patches release estradiol rather than esters, so f = 1.
// adapting the estrannaise curve gives auc = d / k3
const patchTwiceWeeklyParams = IntakeParams(
  f: 1.0,
  auc: 16.792 / 4.3,
  k1: 0.283,
  k2: 5.592,
  k3: 4.3,
);

const patchOnceWeeklyParams = IntakeParams(
  f: 1.0,
  auc: 59.481 / 5.193,
  k1: 0.107,
  k2: 7.842,
  k3: 5.193,
);
// SPDX-SnippetEnd
