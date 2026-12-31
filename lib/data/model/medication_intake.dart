// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
// SPDX-FileContributor: Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:clock/clock.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/custom_mappers.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/dead_space.dart';
import 'package:mona/data/model/dosing_basis.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/injection_type.dart';
import 'package:mona/data/model/mapping_hooks.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/util/timezone_location.dart';
import 'package:mona/util/validators.dart';
import 'package:timezone/timezone.dart' as tz;

part 'medication_intake.mapper.dart';

@MappableClass(
  includeCustomMappers: [
    DecimalStringMapper(),
    TimeOfDayMapper(),
    DateStringMapper(),
  ],
  generateMethods: GenerateMethods.all,
)
class MedicationIntake with MedicationIntakeMappable {
  final int id;
  final TimeOfDay? scheduledTime;
  final Date? scheduledDate;
  final DateTime? takenDateTime; // todo make non nullable ?
  final String? takenTimeZone;
  final Decimal takenDose;
  final Decimal? wastedAmount; // mL
  @MappableField(hook: JsonStringHook())
  final DeadSpace? deadSpace;
  final int? scheduleId;
  bool get isTaken => takenDateTime != null;
  @MappableField(hook: JsonStringHook())
  final Molecule molecule;
  final AdministrationRoute administrationRoute;
  final Ester? ester;
  final int? medicationSupplyItemId;
  @MappableField(hook: JsonStringHook())
  final List<int> consumableSupplyItemIds;
  final String? notes;
  @MappableField(hook: JsonStringHook())
  final List<Placement> placements;
  final DosingBasis dosingBasis;
  final InjectionType? injectionType;

  MedicationIntake({
    int? id,
    this.scheduledTime,
    this.scheduledDate,
    required this.takenDose,
    this.wastedAmount,
    this.deadSpace,
    this.takenDateTime,
    this.takenTimeZone,
    this.scheduleId,
    required this.molecule,
    required this.administrationRoute,
    this.ester,
    this.medicationSupplyItemId,
    this.consumableSupplyItemIds = const [],
    this.notes,
    this.placements = const [],
    required this.dosingBasis,
    this.injectionType,
  }) : id = id ?? clock.now().millisecondsSinceEpoch {
    if (takenDateTime != null && !takenDateTime!.isUtc) {
      throw ArgumentError('takenDateTime must be UTC');
    }
    if (takenDateTime != null && takenTimeZone == null) {
      throw ArgumentError('takenTimeZone must be provided');
    }
  }

  DateTime? get takenLocalDateTime {
    if (takenDateTime == null) return null;

    final location = timeZoneLocation(takenTimeZone!);
    return tz.TZDateTime.from(takenDateTime!, location);
  }

  Date? get takenLocalDate {
    return takenLocalDateTime?.toDate;
  }

  static String? Function(Ester?) esterValidator(
      Molecule? molecule, AdministrationRoute? administrationRoute) {
    return (Ester? value) =>
        requiresEster(molecule, administrationRoute) && value == null
            ? t.requiredField
            : null;
  }

  // coverage:ignore-start
  static String? validateDose(String? value) =>
      requiredStrictlyPositiveDecimal(value);

  static String? validateWastedAmount(String? value) => positiveDecimal(value);

  static String? validateDeadSpace(String? value) => positiveDecimal(value);
  // coverage:ignore-end
}
