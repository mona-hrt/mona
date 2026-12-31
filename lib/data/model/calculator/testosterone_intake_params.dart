// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/calculator/intake_params.dart';

import 'package:mona/data/model/ester.dart';

const double _mgPerLToNgPerDl = 100000;
const double _volumePerKg = 2.0;
const double _hoursPerDay = 24;

class TestosteroneIntakeParams {
  final double estherMw;
  final double formationFraction;
  final double fastShare;
  final double k1Fast;
  final double k1Slow;
  final double k2;
  final double k3;

  const TestosteroneIntakeParams({
    required this.estherMw,
    required this.formationFraction,
    required this.fastShare,
    required this.k1Fast,
    required this.k1Slow,
    required this.k2,
    required this.k3,
  });

  List<IntakeParams> depots(double bodyWeight) {
    final f = formationFraction * _testosteroneMw / estherMw;
    final auc = _mgPerLToNgPerDl / (k3 * _volumePerKg * bodyWeight);
    return [
      IntakeParams(f: f * fastShare, auc: auc, k1: k1Fast, k2: k2, k3: k3),
      IntakeParams(
          f: f * (1 - fastShare), auc: auc, k1: k1Slow, k2: k2, k3: k3),
    ];
  }
}

// SPDX-SnippetBegin
// SPDX-SnippetCopyrightText: 2026 Mihari "LaoZhong-Mihari"
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2
// SPDX-SnippetComment: Used with the permission of the author.
//
// T injection values from HRT-Recorder-PKcomponent-Test by Mihari,
// PKSharedCatalog.json at commit 6136f48. Rates there are per hour.
// https://github.com/LaoZhong-Mihari/HRT-Recorder-PKcomponent-Test
const double _testosteroneMw = 288.42;

const Map<Ester, TestosteroneIntakeParams> defaultTestosteroneInjectionParams =
    {
  Ester.cypionate: TestosteroneIntakeParams(
    estherMw: 412.61,
    formationFraction: 0.06775603562678995,
    fastShare: 0.35,
    k1Fast: 0.016 * _hoursPerDay,
    k1Slow: 0.0018 * _hoursPerDay,
    k2: 0.06 * _hoursPerDay,
    k3: 0.03 * _hoursPerDay,
  ),
  Ester.enanthate: TestosteroneIntakeParams(
    estherMw: 400.59,
    formationFraction: 0.09963018136697789,
    fastShare: 0.35,
    k1Fast: 0.022 * _hoursPerDay,
    k1Slow: 0.0035 * _hoursPerDay,
    k2: 0.12 * _hoursPerDay,
    k3: 0.03 * _hoursPerDay,
  ),
  Ester.undecylate: TestosteroneIntakeParams(
    estherMw: 456.7,
    formationFraction: 0.12940928580278235,
    fastShare: 0.3,
    k1Fast: 0.005 * _hoursPerDay,
    k1Slow: 0.001127743154530867 * _hoursPerDay,
    k2: 0.015 * _hoursPerDay,
    k3: 0.03 * _hoursPerDay,
  ),
};
// SPDX-SnippetEnd
