// SPDX-FileCopyrightText: Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: alix "a1ix2"
// SPDX-FileContributor: minipps <contact@dospuntostr.es>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/calculator/testosterone_intake_params.dart';
import 'package:mona/data/model/dosing_basis.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/util/fractional_days.dart';

bool _isEstradiolInjection(MedicationIntake intake) =>
    intake.molecule == KnownMolecules.estradiol && _isEsterInjection(intake);

bool _isTestosteroneInjection(MedicationIntake intake) =>
    intake.molecule == KnownMolecules.testosterone &&
    _isEsterInjection(intake) &&
    defaultTestosteroneInjectionParams.containsKey(intake.ester);

Hormone? simulatedHormone(MedicationIntake intake) {
  if (!intake.isTaken) return null;
  final dose = intake.takenDose.toDouble();
  if (dose <= 0 || !dose.isFinite) return null;

  if (_isEstradiolInjection(intake) || _isReleaseRatePatch(intake)) {
    return Hormone.estradiol;
  }
  if (_isTestosteroneInjection(intake)) return Hormone.testosterone;
  return null;
}

bool isSimulated(MedicationIntake intake) => simulatedHormone(intake) != null;

bool _isEsterInjection(MedicationIntake intake) =>
    intake.administrationRoute == AdministrationRoute.injection &&
    intake.ester != null;

bool _isReleaseRatePatch(MedicationIntake intake) =>
    intake.administrationRoute == AdministrationRoute.patch &&
    intake.dosingBasis == DosingBasis.releaseRate &&
    intake.molecule == KnownMolecules.estradiol;

final double _inactiveDecay = math.log(1e6);
const double _equalRatesThreshold = 1e-8;

/// Level in pg/mL or ng/dL, [elapsed] days after one injection of [dose] mg.
double singleIntakeConcentration(
    IntakeParams params, double dose, double elapsed) {
  final IntakeParams(:f, :auc, :k1, :k2, :k3) = params;

  // e^(−k_min × t) = 1e-6 <=> t = ln(1e6) / k_min
  final inactiveWindow = _inactiveDecay / math.min(k1, math.min(k2, k3));
  if (elapsed <= 0 || elapsed >= inactiveWindow) return 0.0;

  final sum = _batemanSum(k1, k2, k3, elapsed);
  return dose * f * auc * k1 * k2 * k3 * sum;
}

/// Level in pg/mL, [elapsed] days after applying a patch releasing [rate]
/// µg/day, removed after [daysWorn] days.
double patchConcentration(
    IntakeParams params, double rate, double daysWorn, double elapsed) {
  // removing the patch is like a negative dose of what's left in it,
  // which is e^(−k1 × daysWorn) of the dose.
  final leftover = math.exp(-params.k1 * daysWorn);
  final level = singleIntakeConcentration(params, rate, elapsed) -
      leftover * singleIntakeConcentration(params, rate, elapsed - daysWorn);
  return math.max(0.0, level);
}

/// Bateman sum S for the chain [k1] -> [k2] -> [k3], with t = [elapsed].
double _batemanSum(double k1, double k2, double k3, double elapsed) {
  bool equal(double a, double b) =>
      (a - b).abs() * elapsed <= _equalRatesThreshold;

  final k1k2 = equal(k1, k2);
  final k1k3 = equal(k1, k3);
  final k2k3 = equal(k2, k3);

  if ((k1k2 && k1k3) || (k1k2 && k2k3) || (k1k3 && k2k3)) {
    return _equalRatesLimit(k1, elapsed);
  }
  if (k1k2) return _repeatedRateLimit(k1, k3, elapsed);
  if (k1k3) return _repeatedRateLimit(k1, k2, elapsed);
  if (k2k3) return _repeatedRateLimit(k2, k1, elapsed);

  return _distinctRatesSum(k1, k2, k3, elapsed);
}

// k1, k2 -> k3 = k:  S -> t² e^(−k t) / 2
double _equalRatesLimit(double k, double elapsed) =>
    elapsed * elapsed * math.exp(-k * elapsed) / 2;

// limit of S at rates r, r and s, with r = [repeated] and s = [other]
// S -> (e^(−s t) + e^(−r t) ((s − r) t − 1)) / (s − r)²
double _repeatedRateLimit(double repeated, double other, double elapsed) {
  final gap = other - repeated;
  return (math.exp(-other * elapsed) +
          math.exp(-repeated * elapsed) * (gap * elapsed - 1)) /
      (gap * gap);
}

double _distinctRatesSum(double k1, double k2, double k3, double elapsed) {
  final part1 = math.exp(-k1 * elapsed) / ((k1 - k2) * (k1 - k3));
  final part2 = math.exp(-k2 * elapsed) / ((k1 - k2) * (k2 - k3));
  final part3 = math.exp(-k3 * elapsed) / ((k1 - k3) * (k2 - k3));

  return part1 - part2 + part3;
}

typedef _SimulationIntake = ({
  IntakeParams params,
  double dose,
  DateTime time,
  double? daysWorn,
});

/// We don't track when a patch comes off, so we assume it's until the next logged one from that schedule.
Iterable<_SimulationIntake> _patches(List<MedicationIntake> patches) sync* {
  for (final schedule in groupBy(patches, (p) => p.scheduleId).values) {
    schedule.sortBy((p) => p.takenDateTime!);
    final gaps = [
      for (var i = 1; i < schedule.length; i++)
        schedule[i]
            .takenDateTime!
            .difference(schedule[i - 1].takenDateTime!)
            .inFractionalDays,
    ];
    final median = gaps.isEmpty ? 0.0 : ([...gaps]..sort())[gaps.length ~/ 2];
    final weekly = median > 5.0;
    final params = weekly ? patchOnceWeeklyParams : patchTwiceWeeklyParams;
    final lastWear = weekly ? 7.0 : 3.5;

    for (final (i, patch) in schedule.indexed) {
      yield (
        params: params,
        dose: patch.takenDose.toDouble(),
        time: patch.takenDateTime!,
        daysWorn: math.min(i < gaps.length ? gaps[i] : lastWear, 7.0),
      );
    }
  }
}

class HormoneSimulation {
  final Map<Hormone, List<_SimulationIntake>> _intakes;

  HormoneSimulation(
    List<MedicationIntake> intakes,
    Map<Ester, IntakeParams> params, {
    required Decimal bodyWeight,
    Map<Ester, TestosteroneIntakeParams> testosteroneParams =
        defaultTestosteroneInjectionParams,
  }) : _intakes = {
          Hormone.estradiol: [
            for (final intake in intakes)
              if (isSimulated(intake) && _isEsterInjection(intake))
                (
                  params: params[intake.ester!]!,
                  dose: intake.takenDose.toDouble(),
                  time: intake.takenDateTime!,
                  daysWorn: null,
                ),
            ..._patches([
              for (final intake in intakes)
                if (isSimulated(intake) && _isReleaseRatePatch(intake)) intake,
            ]),
          ],
          Hormone.testosterone: [
            for (final intake in intakes)
              if (simulatedHormone(intake) == Hormone.testosterone)
                for (final depot in testosteroneParams[intake.ester!]!
                    .depots(bodyWeight.toDouble()))
                  (
                    params: depot,
                    dose: intake.takenDose.toDouble(),
                    time: intake.takenDateTime!,
                    daysWorn: null,
                  ),
          ],
        };

  double levelAt(Hormone hormone, DateTime t) =>
      (_intakes[hormone] ?? const []).map((intake) {
        final elapsed = t.difference(intake.time).inFractionalDays;
        final daysWorn = intake.daysWorn;
        return daysWorn == null
            ? singleIntakeConcentration(intake.params, intake.dose, elapsed)
            : patchConcentration(intake.params, intake.dose, daysWorn, elapsed);
      }).fold(0.0, (sum, val) => sum + val);
}
