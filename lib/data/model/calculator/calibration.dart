// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;
import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/units.dart';

enum LabExclusion { notExact, notPositive, lowModel }

class RatioCalibration {
  final double factor;
  final List<BloodTest> used;
  final List<(BloodTest, LabExclusion)> excluded;
  RatioCalibration(this.factor, this.used, this.excluded);
}

RatioCalibration fitRatio(
    List<BloodTest> labs, double Function(DateTime t) level, // pg/mL
    {required double minModel,
    double lambda = 0.2}) {
  var rSum = 0.0;

  for (final lab in usableLabs(labs, level, minModel)) {
    final value = lab.estradiolLevels!.inUnit(EstradiolUnit.pg_mL).toDouble();
    rSum += math.log(value / level(lab.dateTime));
  }
  final lnfactor = rSum / (usableLabsCount(labs, level, minModel) + lambda);
  final factor = math.exp(lnfactor).clamp(0.1, 10.0);
  return RatioCalibration(factor, usableLabs(labs, level, minModel),
      excludedLabs(labs, level, minModel));
}

bool isUsable(BloodTest test, double model, double minModel) =>
    test.estradiolLevels != null &&
    test.estradiolLevels!.inUnit(EstradiolUnit.pg_mL).toDouble() > 0.0 &&
    model >= minModel &&
    test.estradiolLevels!.comparison == ValueComparison.equal;

LabExclusion labExclusion(BloodTest test, double model, double minModel) {
  if (test.estradiolLevels == null) {
    return LabExclusion.notExact;
  }
  final value = test.estradiolLevels!.inUnit(EstradiolUnit.pg_mL).toDouble();
  if (model < minModel) {
    return LabExclusion.lowModel;
  }
  if (value <= 0.0) {
    return LabExclusion.notPositive;
  }
  return LabExclusion.notExact;
}

List<BloodTest> usableLabs(List<BloodTest> bloodTests,
        double Function(DateTime t) level, double minModel) =>
    bloodTests
        .where((test) => isUsable(test, level(test.dateTime), minModel))
        .toList();

List<(BloodTest, LabExclusion)> excludedLabs(List<BloodTest> bloodTests,
        double Function(DateTime t) level, double minModel) =>
    bloodTests
        .where((test) => !isUsable(test, level(test.dateTime), minModel))
        .map((test) =>
            (test, labExclusion(test, level(test.dateTime), minModel)))
        .toList();

int usableLabsCount(List<BloodTest> bloodTests,
        double Function(DateTime t) level, double minModel) =>
    usableLabs(bloodTests, level, minModel).length;
