// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: minipps <contact@dospuntostr.es>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'dart:math' as math;

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/calculator/hormone_simulation.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/molecule.dart';

import '../../../fixtures.dart';

void main() {
  group('HormoneSimulation', () {
    test('uses the params it is given', () {
      // Arrange
      final intakes = [aSimulatedInjection(ester: Ester.valerate)];
      final valerate = defaultInjectionParams[Ester.valerate]!;
      final params = {
        Ester.valerate: IntakeParams(
          f: 2 * valerate.f,
          auc: valerate.auc,
          k1: valerate.k1,
          k2: valerate.k2,
          k3: valerate.k3,
        ),
      };

      // Act
      final level =
          HormoneSimulation(intakes, params, bodyWeight: Decimal.parse('70.0'))
              .levelAt(Hormone.estradiol, simulationDay(1.6922));

      // Assert
      expect(level, closeTo(2 * 73.509, 1e-3));
    });

    test(
        'adds nothing to the estradiol level for an intake it does not simulate',
        () {
      // Arrange
      final intakes = [
        aSimulatedInjection(),
        aSimulatedInjection()
            .copyWith(administrationRoute: AdministrationRoute.patch),
      ];

      // Act
      final level = HormoneSimulation(intakes, defaultInjectionParams,
              bodyWeight: Decimal.parse('70.0'))
          .levelAt(Hormone.estradiol, simulationDay(1.6922));

      // Assert
      expect(level, closeTo(73.509, 1e-3));
    });

    test('a patch is worn until the next one of its schedule', () {
      // Arrange
      final intakes = [aSimulatedPatch(day: 0.0), aSimulatedPatch(day: 3.5)];

      // Act
      final level = HormoneSimulation(intakes, defaultInjectionParams,
              bodyWeight: Decimal.parse('70.0'))
          .levelAt(Hormone.estradiol, simulationDay(4.0));

      // Assert
      expect(
          level,
          closeTo(
              patchConcentration(patchTwiceWeeklyParams, 100, 3.5, 4.0) +
                  patchConcentration(patchTwiceWeeklyParams, 100, 3.5, 0.5),
              1e-9));
    });

    test('patches of another schedule do not remove each other', () {
      // Arrange
      final intakes = [
        aSimulatedPatch(day: 0.0),
        aSimulatedPatch(day: 1.0, scheduleId: 2)
      ];

      // Act
      final level = HormoneSimulation(intakes, defaultInjectionParams,
              bodyWeight: Decimal.parse('70.0'))
          .levelAt(Hormone.estradiol, simulationDay(2.0));

      // Assert
      expect(
          level,
          closeTo(
              patchConcentration(patchTwiceWeeklyParams, 100, 3.5, 2.0) +
                  patchConcentration(patchTwiceWeeklyParams, 100, 3.5, 1.0),
              1e-9));
    });

    test('weekly changes use the once weekly fit, with one missed change', () {
      // Arrange
      final intakes = [
        aSimulatedPatch(day: 0.0),
        aSimulatedPatch(day: 7.0),
        aSimulatedPatch(day: 21.0),
      ];

      // Act
      final level = HormoneSimulation(intakes, defaultInjectionParams,
              bodyWeight: Decimal.parse('70.0'))
          .levelAt(Hormone.estradiol, simulationDay(22.0));

      // Assert
      expect(
          level,
          closeTo(
              patchConcentration(patchOnceWeeklyParams, 100, 7.0, 22.0) +
                  patchConcentration(patchOnceWeeklyParams, 100, 7.0, 15.0) +
                  patchConcentration(patchOnceWeeklyParams, 100, 7.0, 1.0),
              1e-9));
    });

    test('the testosterone level ignores estradiol doses', () {
      // Arrange
      final intakes = [aSimulatedInjection(ester: Ester.valerate)];

      // Act
      final level = HormoneSimulation(intakes, defaultInjectionParams,
              bodyWeight: Decimal.parse('70.0'))
          .levelAt(Hormone.testosterone, simulationDay(1.6922));

      // Assert
      expect(level, 0.0);
    });
  });

  group('isSimulated', () {
    final injection = aSimulatedInjection();

    final cases = [
      (
        intake: 'an estradiol injection with an ester',
        value: injection,
        expected: true,
      ),
      (
        intake: 'a testosterone injection',
        value: injection.copyWith(molecule: KnownMolecules.testosterone),
        expected: false,
      ),
      (
        intake: 'an injection with no ester',
        value: injection.copyWith(ester: null),
        expected: false,
      ),
      (
        intake: 'an estradiol patch dosed by mass',
        value:
            injection.copyWith(administrationRoute: AdministrationRoute.patch),
        expected: false,
      ),
      (
        intake: 'an estradiol patch dosed by release rate',
        value: aSimulatedPatch(),
        expected: true,
      ),
      (
        intake: 'an estradiol gel',
        value: aSimulatedPatch()
            .copyWith(administrationRoute: AdministrationRoute.gel),
        expected: false,
      ),
      (
        intake: 'an injection not taken',
        value: injection.copyWith(takenDateTime: null, takenTimeZone: null),
        expected: false,
      ),
      (
        intake: 'an injection of -1 mg',
        value: injection.copyWith(takenDose: Decimal.fromInt(-1)),
        expected: false,
      ),
      (
        intake: 'an injection of 0 mg',
        value: injection.copyWith(takenDose: Decimal.zero),
        expected: false,
      ),
      (
        intake: 'an injection of 1e400 mg',
        value: injection.copyWith(
            takenDose: Decimal.fromBigInt(BigInt.from(10).pow(400))),
        expected: false,
      ),
    ];

    for (final c in cases) {
      test('${c.intake} is simulated: ${c.expected}', () {
        // Act
        final simulated = isSimulated(c.value);

        // Assert
        expect(simulated, c.expected);
      });
    }
  });

  group('singleIntakeConcentration', () {
    final enanthate = defaultInjectionParams[Ester.enanthate]!;
    final IntakeParams(:k1, :k2, :k3) = enanthate;

    final cases = [
      (rates: 'k1 equal to k3', k1: k3, k2: k2, k3: k3, level: 44.999748),
      (rates: 'k1 equal to k2', k1: k2, k2: k2, k3: k3, level: 18.860433),
      (rates: 'k2 equal to k3', k1: k1, k2: k3, k3: k3, level: 32.944842),
      (rates: 'all rates equal', k1: k3, k2: k3, k3: k3, level: 59.293969),
      (
        rates: 'k1 within 1e-14 of k3',
        k1: k3 * (1 + 1e-14),
        k2: k2,
        k3: k3,
        level: 44.999748,
      ),
    ];

    for (final c in cases) {
      test('1 mg with ${c.rates} is ${c.level} pg/mL on day 7', () {
        // Arrange
        final params = IntakeParams(
          f: enanthate.f,
          auc: enanthate.auc,
          k1: c.k1,
          k2: c.k2,
          k3: c.k3,
        );

        // Act
        final level = singleIntakeConcentration(params, 1.0, 7.0);

        // Assert
        expect(level, closeTo(c.level, 1e-3));
      });
    }

    test('1 mg valerate is zero ln(1e6) / k1 days after the injection', () {
      // Arrange
      final valerate = defaultInjectionParams[Ester.valerate]!;
      final inactiveWindow = math.log(1e6) / valerate.k1;

      // Act
      final level = singleIntakeConcentration(valerate, 1.0, inactiveWindow);

      // Assert
      expect(level, 0.0);
    });

    test('100 mg undecylate is still 0.083 pg/mL on day 400', () {
      // Arrange
      final undecylate = defaultInjectionParams[Ester.undecylate]!;

      // Act
      final level = singleIntakeConcentration(undecylate, 100.0, 400.0);

      // Assert
      expect(level, closeTo(0.083385, 1e-6));
    });
  });

  group('singleTestosteroneIntakeConcentration', () {
    final cases = [
      (
        ester: Ester.cypionate,
        dose: 100,
        day: 1,
        weight: 70,
        level: 177.721619
      ),
      (
        ester: Ester.cypionate,
        dose: 100,
        day: 7,
        weight: 70,
        level: 213.154377
      ),
      (ester: Ester.cypionate, dose: 200, day: 3, weight: 70, level: 758),
      (
        ester: Ester.enanthate,
        dose: 100,
        day: 1,
        weight: 70,
        level: 529.622647
      ),
      (
        ester: Ester.enanthate,
        dose: 100,
        day: 7,
        weight: 70,
        level: 355.191534
      ),
      (
        ester: Ester.enanthate,
        dose: 100,
        day: 1,
        weight: 50,
        level: 741.471705
      ),
      (
        ester: Ester.undecylate,
        dose: 1000,
        day: 7,
        weight: 70,
        level: 2757.295200
      ),
      (
        ester: Ester.undecylate,
        dose: 1000,
        day: 70,
        weight: 70,
        level: 260.710111
      )
    ];
    for (final c in cases) {
      test(
          '${c.dose} mg ${c.ester.name} at ${c.weight} kg '
          'is ${c.level} ng/dL on day ${c.day}', () {
        // Arrange
        final intakes = [
          aSimulatedTestosteroneInjection(
              ester: c.ester, dose: Decimal.fromInt(c.dose)),
        ];

        // Act
        final level = HormoneSimulation(intakes, defaultInjectionParams,
                bodyWeight: c.weight.toDecimal())
            .levelAt(Hormone.testosterone, simulationDay(c.day.toDouble()));

        // Assert
        expect(level, closeTo(c.level, 1e-3));
      });
    }
  });
  group('patchConcentration', () {
    // Reference values from estrannaise.js e2Patch3C, 100 µg/day.
    final cases = [
      (
        fit: 'twice weekly',
        params: patchTwiceWeeklyParams,
        daysWorn: 3.5,
        day: 1.0,
        level: 88.390309
      ),
      (
        fit: 'twice weekly',
        params: patchTwiceWeeklyParams,
        daysWorn: 3.5,
        day: 3.5,
        level: 46.277661
      ),
      (
        fit: 'twice weekly',
        params: patchTwiceWeeklyParams,
        daysWorn: 3.5,
        day: 4.0,
        level: 13.366150
      ),
      (
        fit: 'twice weekly',
        params: patchTwiceWeeklyParams,
        daysWorn: 7.0,
        day: 8.0,
        level: 0.759080
      ),
      (
        fit: 'once weekly',
        params: patchOnceWeeklyParams,
        daysWorn: 7.0,
        day: 5.0,
        level: 74.302710
      ),
      (
        fit: 'once weekly',
        params: patchOnceWeeklyParams,
        daysWorn: 7.0,
        day: 8.0,
        level: 0.927839
      ),
    ];

    for (final c in cases) {
      test(
          '${c.fit} worn ${c.daysWorn} days is ${c.level} pg/mL on day ${c.day}',
          () {
        // Act
        final level = patchConcentration(c.params, 100, c.daysWorn, c.day);

        // Assert
        expect(level, closeTo(c.level, 1e-5));
      });
    }

    test('is zero before the patch is applied', () {
      // Act
      final level = patchConcentration(patchTwiceWeeklyParams, 100, 3.5, -1);

      // Assert
      expect(level, 0.0);
    });
  });
}
