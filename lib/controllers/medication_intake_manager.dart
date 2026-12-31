// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:collection/collection.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:mona/controllers/supply_item_manager.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/dead_space.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/injection_type.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/model/medication_supply_item.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/data/providers/supply_item_provider.dart';
import 'package:mona/services/preferences_service.dart';
import '../data/model/medication_intake.dart';
import '../data/providers/medication_intake_provider.dart';

final Decimal microlitersToMilliliters = Decimal.parse('0.001');

class MedicationIntakeManager {
  final MedicationIntakeProvider _medicationIntakeProvider;
  final SupplyItemProvider _supplyItemProvider;
  final PreferencesService _preferencesService;

  MedicationIntakeManager(this._medicationIntakeProvider,
      this._supplyItemProvider, this._preferencesService);

  Future<void> takeMedication({
    required Decimal takenDose,
    Date? scheduledDate,
    TimeOfDay? scheduledTime,
    required DateTime takenDateTime,
    MedicationSupplyItem? medicationItem,
    List<ConsumableSupplyItem> consumableItems = const [],
    required MedicationSchedule schedule,
    DeadSpace? deadSpace,
    String? notes,
    Decimal? wastedAmount, // in mL
    List<Placement> placements = const [],
    InjectionType? injectionType,
  }) async {
    if (!takenDateTime.isUtc) {
      throw ArgumentError('takenDateTime must be in UTC');
    }

    final timezone = await FlutterTimezone.getLocalTimezone();
    final tzName = timezone.identifier;

    await _medicationIntakeProvider.add(MedicationIntake(
      takenDose: takenDose,
      scheduledDate: scheduledDate,
      scheduledTime: scheduledTime,
      takenDateTime: takenDateTime,
      takenTimeZone: tzName,
      scheduleId: schedule.id,
      molecule: schedule.molecule,
      administrationRoute: schedule.administrationRoute,
      ester: schedule.ester,
      medicationSupplyItemId: medicationItem?.id,
      consumableSupplyItemIds: consumableItems.map((item) => item.id).toList(),
      notes: notes,
      wastedAmount: wastedAmount,
      deadSpace: deadSpace,
      placements: placements,
      dosingBasis: schedule.dosingBasis,
      injectionType: injectionType,
    ));

    final itemManager = SupplyItemManager(_supplyItemProvider);

    for (final group in consumableItems.groupListsBy((g) => g.id).values) {
      await itemManager.use(group.first, quantity: group.length);
    }

    if (medicationItem != null) {
      if (deadSpace != null && deadSpace.value > Decimal.zero) {
        takenDose +=
            medicationItem.getDose(deadSpace.value * microlitersToMilliliters);
      }
      if (wastedAmount != null && wastedAmount > Decimal.zero) {
        takenDose += medicationItem.getDose(wastedAmount);
      }
      await itemManager.useDose(medicationItem, takenDose);
    }
  }

  Future<void> deleteIntake(MedicationIntake intake) async {
    await _medicationIntakeProvider.deleteIntake(intake);

    final itemManager = SupplyItemManager(_supplyItemProvider);

    for (final group in _consumableItemsByIds(intake.consumableSupplyItemIds)
        .groupListsBy((g) => g.id)
        .values) {
      await itemManager.putBack(group.first, quantity: group.length);
    }

    final medicationItem = _supplyItemProvider
        .getItemById(intake.medicationSupplyItemId) as MedicationSupplyItem?;
    if (medicationItem != null) {
      final wastedDose =
          medicationItem.getDose(intake.wastedAmount ?? Decimal.zero);
      final deadSpaceDose = medicationItem.getDose(
          (intake.deadSpace?.value ?? Decimal.zero) * microlitersToMilliliters);
      await itemManager.useDose(
          medicationItem, -(intake.takenDose + wastedDose + deadSpaceDose));
    }
  }

  Future<void> editIntake(
    MedicationIntake intake, {
    Ester? ester,
    required Decimal takenDose,
    Decimal? wastedAmount,
    DeadSpace? deadSpace,
    required DateTime takenDateTime,
    required String takenTimeZone,
    MedicationSupplyItem? medicationItem,
    List<ConsumableSupplyItem> consumableItems = const [],
    String? notes,
    List<Placement> placements = const [],
    InjectionType? injectionType,
  }) async {
    if (!takenDateTime.isUtc) {
      throw ArgumentError('takenDateTime must be in UTC');
    }

    final itemManager = SupplyItemManager(_supplyItemProvider);

    final previousCounts = _countById(intake.consumableSupplyItemIds);
    final newCounts = _countById(consumableItems.map((g) => g.id));

    final removedIds =
        previousCounts.keys.where((id) => !newCounts.containsKey(id)).toList();
    final itemById = {
      for (final consumable in consumableItems) consumable.id: consumable,
      for (final consumable in _consumableItemsByIds(removedIds))
        consumable.id: consumable,
    };

    for (final id in {...previousCounts.keys, ...newCounts.keys}) {
      final delta = (newCounts[id] ?? 0) - (previousCounts[id] ?? 0);
      final consumable = itemById[id];
      if (consumable == null || delta == 0) continue;
      if (delta > 0) {
        await itemManager.use(consumable, quantity: delta);
      } else {
        await itemManager.putBack(consumable, quantity: -delta);
      }
    }

    final previousMedication = _supplyItemProvider
        .getItemById(intake.medicationSupplyItemId) as MedicationSupplyItem?;
    final newMedication = medicationItem;

    final previousUsedDose = previousMedication == null
        ? Decimal.zero
        : intake.takenDose +
            previousMedication.getDose(intake.wastedAmount ?? Decimal.zero) +
            previousMedication.getDose(
                (intake.deadSpace?.value ?? Decimal.zero) *
                    microlitersToMilliliters);
    final newUsedDose = newMedication == null
        ? Decimal.zero
        : takenDose +
            newMedication.getDose(wastedAmount ?? Decimal.zero) +
            newMedication.getDose(
                (deadSpace?.value ?? Decimal.zero) * microlitersToMilliliters);

    await itemManager.switchDoses(
      previousMedication,
      newMedication,
      previousUsedDose,
      newUsedDose,
    );

    await _medicationIntakeProvider.updateIntake(intake.copyWith(
      ester: ester,
      takenDateTime: takenDateTime,
      takenTimeZone: takenTimeZone,
      takenDose: takenDose,
      wastedAmount: wastedAmount,
      deadSpace: deadSpace,
      medicationSupplyItemId: medicationItem?.id,
      consumableSupplyItemIds: consumableItems.map((item) => item.id).toList(),
      notes: notes,
      placements: placements,
      injectionType: injectionType,
    ));
  }

  List<Placement> getOrderedPlacements({required int scheduleId}) {
    final placementsList = _preferencesService.placementsList;
    final perSchedule = _preferencesService.placementSuggestionPerSchedule;

    final history = perSchedule
        ? _medicationIntakeProvider.getTakenIntakesDescForSchedule(scheduleId)
        : _medicationIntakeProvider.takenIntakesSortedDesc;

    DateTime lastUsed(Placement placement) {
      return history
              .firstWhereOrNull(
                (intake) => intake.placements.contains(placement),
              )
              ?.takenDateTime ??
          DateTime.fromMillisecondsSinceEpoch(0);
    }

    final ordered = [...placementsList];
    ordered.sort((a, b) {
      final byLastUsed = lastUsed(a).compareTo(lastUsed(b));
      if (byLastUsed != 0) return byLastUsed;
      return placementsList.indexOf(a).compareTo(placementsList.indexOf(b));
    });
    return ordered;
  }

  Placement? suggestNextPlacement({required int scheduleId}) =>
      getOrderedPlacements(scheduleId: scheduleId).firstOrNull;

  InjectionType? suggestInjectionType({required int scheduleId}) {
    final lastIntake =
        _medicationIntakeProvider.getLastTakenIntakeForSchedule(scheduleId);

    if (lastIntake == null ||
        lastIntake.administrationRoute != AdministrationRoute.injection) {
      return null;
    }

    return lastIntake.injectionType;
  }

  DeadSpace? suggestDeadSpace({required int scheduleId}) {
    final lastIntake =
        _medicationIntakeProvider.getLastTakenIntakeForSchedule(scheduleId);

    if (lastIntake == null ||
        lastIntake.administrationRoute != AdministrationRoute.injection) {
      return null;
    }

    return lastIntake.deadSpace;
  }

  static DeadSpacePreset? deadSpacePresetFromConsumables(
      List<ConsumableSupplyItem> consumables) {
    final needleTypes = [
      null,
      for (final needle in consumables.whereType<Needle>()) needle.needleType,
    ];
    final presets = consumables
        .whereType<Syringe>()
        .expand((syringe) => needleTypes.map((needleType) =>
            DeadSpacePreset.of(syringe.syringeType, needleType)))
        .nonNulls;
    return minBy(presets, (preset) => preset.value);
  }

  static DeadSpace? updatedDeadSpaceWithConsumables(
      DeadSpace? current, List<ConsumableSupplyItem> consumables) {
    if (current is CustomDeadSpace) return current;
    final match = deadSpacePresetFromConsumables(consumables);
    return match == null ? current : PresetDeadSpace(match);
  }

  MedicationSupplyItem? suggestMedicationItem({
    required MedicationSchedule schedule,
  }) {
    final lastIntake =
        _medicationIntakeProvider.getLastTakenIntakeForSchedule(schedule.id);
    final previous =
        _supplyItemProvider.getItemById(lastIntake?.medicationSupplyItemId);

    if (previous is MedicationSupplyItem &&
        previous.molecule == schedule.molecule &&
        previous.administrationRoute == schedule.administrationRoute &&
        previous.ester == schedule.ester) {
      return previous;
    }

    return _supplyItemProvider.getMostUsedItemForMedication(
      schedule.molecule,
      schedule.administrationRoute,
      schedule.ester,
    );
  }

  List<ConsumableSupplyItem> suggestConsumableItems({
    required MedicationSchedule schedule,
  }) {
    final lastIntake =
        _medicationIntakeProvider.getLastTakenIntakeForSchedule(schedule.id);
    if (lastIntake == null) return const [];
    return _consumableItemsByIds(lastIntake.consumableSupplyItemIds);
  }

  List<ConsumableSupplyItem> _consumableItemsByIds(List<int> ids) =>
      _supplyItemProvider
          .getItemsByIds(ids)
          .whereType<ConsumableSupplyItem>()
          .toList();

  Map<int, int> _countById(Iterable<int> ids) {
    final counts = <int, int>{};
    for (final id in ids) {
      counts[id] = (counts[id] ?? 0) + 1;
    }
    return counts;
  }
}
