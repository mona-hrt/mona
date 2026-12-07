// SPDX-FileCopyrightText: Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: alix "a1ix2"
// SPDX-FileContributor: minipps <contact@dospuntostr.es>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/injection_params.dart';
import 'package:mona/data/model/dosing_basis.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/util/fractional_days.dart';

bool isSimulated(MedicationIntake intake) {
  if (!intake.isTaken ||
      intake.molecule != KnownMolecules.estradiol ||
      !(_isEsterInjection(intake) || _isReleaseRatePatch(intake))) {
    return false;
  }

  final dose = intake.takenDose.toDouble();
  return dose > 0 && dose.isFinite;
}

bool _isEsterInjection(MedicationIntake intake) =>
    intake.administrationRoute == AdministrationRoute.injection &&
    intake.ester != null;

bool _isReleaseRatePatch(MedicationIntake intake) =>
    intake.administrationRoute == AdministrationRoute.patch &&
    intake.dosingBasis == DosingBasis.releaseRate;

final double _inactiveDecay = math.log(1e6);
const double _equalRatesThreshold = 1e-8;

/// Level in pg/mL, [elapsed] days after one injection of [dose] mg.
double singleInjectionConcentration(
    InjectionParams params, double dose, double elapsed) {
  final InjectionParams(:f, :auc, :k1, :k2, :k3) = params;

  // e^(−k_min × t) = 1e-6 <=> t = ln(1e6) / k_min
  final inactiveWindow = _inactiveDecay / math.min(k1, math.min(k2, k3));
  if (elapsed <= 0 || elapsed >= inactiveWindow) return 0.0;

  final sum = _batemanSum(k1, k2, k3, elapsed);
  return dose * f * auc * k1 * k2 * k3 * sum;
}

/// Level in pg/mL, [elapsed] days after applying a patch releasing [rate]
/// µg/day, removed after [wear] days.
double patchConcentration(
    InjectionParams params, double rate, double wear, double elapsed) {
  // removing the patch is like a negative dose of what's left in it,
  // which is e^(−k1 × wear) of the dose left in it.
  final leftover = math.exp(-params.k1 * wear);
  final level = singleInjectionConcentration(params, rate, elapsed) -
      leftover * singleInjectionConcentration(params, rate, elapsed - wear);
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
  InjectionParams params,
  double dose,
  DateTime time,
  double? wear, // days, null for injections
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
        wear: math.min(i < gaps.length ? gaps[i] : lastWear, 7.0),
      );
    }
  }
}

class HormoneSimulation {
  final Map<Hormone, List<_SimulationIntake>> _intakes;

  HormoneSimulation(
      List<MedicationIntake> intakes, Map<Ester, InjectionParams> params)
      : _intakes = {
          Hormone.estradiol: [
            for (final intake in intakes)
              if (isSimulated(intake) && _isEsterInjection(intake))
                (
                  params: params[intake.ester!]!,
                  dose: intake.takenDose.toDouble(),
                  time: intake.takenDateTime!,
                  wear: null,
                ),
            ..._patches([
              for (final intake in intakes)
                if (isSimulated(intake) && _isReleaseRatePatch(intake)) intake,
            ]),
          ],
        };

  double levelAt(Hormone hormone, DateTime t) =>
      (_intakes[hormone] ?? const []).map((intake) {
        final elapsed = t.difference(intake.time).inFractionalDays;
        final wear = intake.wear;
        return wear == null
            ? singleInjectionConcentration(intake.params, intake.dose, elapsed)
            : patchConcentration(intake.params, intake.dose, wear, elapsed);
      }).fold(0.0, (sum, val) => sum + val);
}
