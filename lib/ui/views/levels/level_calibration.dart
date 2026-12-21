// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:mona/data/model/blood_test.dart';
import 'package:mona/data/model/calculator/calibration.dart';
import 'package:mona/data/model/calculator/hormone_simulation.dart';
import 'package:mona/data/model/calculator/intake_params.dart';
import 'package:mona/data/model/hormone.dart';
import 'package:mona/data/model/medication_intake.dart';

double calculateFactor(
    List<BloodTest> labs, List<MedicationIntake> intakes, bool doCalibration) {
  if (labs.isEmpty || !doCalibration) return 1.0;

  final simulation = HormoneSimulation(intakes, defaultInjectionParams);
  return fitRatio(labs, (t) => simulation.levelAt(Hormone.estradiol, t),
          minModel: 10.0)
      .factor;
}

double minModel(Hormone hormone) => switch (hormone) {
      Hormone.estradiol => 10.0, // pg/mL
      Hormone.testosterone => 20.0, // ng/dL
    };
