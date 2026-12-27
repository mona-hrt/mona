// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'dart:math' as math;
import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/units.dart';

enum LabExclusion { notExact, notPositive, lowModel }

class RatioCalibration {
  final double factor;
  final List<BloodTest> used;
  final List<(BloodTest, LabExclusion)> excluded;
  RatioCalibration(this.factor, this.used, this.excluded);
}

RatioCalibration fitRatio(
    List<BloodTest> bloodTests,
    double Function(DateTime t) level, // pg/mL
    Hormone hormone,
    {required double minModel,
    double lambda = 0.2}) {
  final used = <BloodTest>[];
  final excluded = <(BloodTest, LabExclusion)>[];
  var rSum = 0.0;

  for (final lab in bloodTests) {
    final labLevel = lab.levelOf(hormone);
    if (labLevel == null) continue;

    final value = switch (hormone) {
      Hormone.estradiol =>
        lab.estradiolLevels!.inUnit(EstradiolUnit.pg_mL).toDouble(),
      Hormone.testosterone =>
        lab.testosteroneLevels!.inUnit(TestosteroneUnit.ng_dL).toDouble(),
    };
    final model = level(lab.dateTime);

    final exclusion = _exclusion(labLevel.comparison, value, model, minModel);
    if (exclusion != null) {
      excluded.add((lab, exclusion));
      continue;
    }

    used.add(lab);
    rSum += math.log(value / model);
  }

  final lnfactor = rSum / (used.length + lambda);
  final factor = math.exp(lnfactor).clamp(0.1, 10.0);
  return RatioCalibration(factor, used, excluded);
}

LabExclusion? _exclusion(
    ValueComparison comparison, double value, double model, double minModel) {
  if (comparison != ValueComparison.equal) return LabExclusion.notExact;
  if (value <= 0.0) return LabExclusion.notPositive;
  if (model < minModel) return LabExclusion.lowModel;
  return null;
}
