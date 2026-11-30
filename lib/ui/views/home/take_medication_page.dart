// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: Frozzie "Frozzie89"
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/controllers/medication_intake_manager.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/dead_space_choice.dart';
import 'package:mona/data/model/injection_type.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/model/medication_schedule.dart';
import 'package:mona/data/model/medication_supply_item.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/data/model/supply_item.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/supply_item_provider.dart';
import 'package:mona/i18n/helpers/molecule_l10n.dart';
import 'package:mona/i18n/helpers/supply_item_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/widgets/dead_space_picker.dart';
import 'package:mona/ui/widgets/forms/form_datetime_field.dart';
import 'package:mona/ui/widgets/forms/form_info_text.dart';
import 'package:mona/ui/widgets/forms/form_spacer.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/ui/widgets/forms/model_form.dart';
import 'package:mona/ui/widgets/injection_type_picker.dart';
import 'package:mona/ui/widgets/intake_supply_picker.dart';
import 'package:mona/ui/widgets/placement_picker.dart';
import 'package:mona/util/regex_patterns.dart';
import 'package:mona/util/string_parsing.dart';
import 'package:provider/provider.dart';

class TakeMedicationPage extends StatefulWidget {
  final MedicationSchedule schedule;

  final TimeOfDay? scheduledTime;

  TakeMedicationPage(this.schedule, {this.scheduledTime});

  @override
  State<TakeMedicationPage> createState() => _TakeMedicationPageState();
}

class _TakeMedicationPageState extends State<TakeMedicationPage> {
  late DateTime _takenDate;
  late TextEditingController _takenDoseController;
  late Decimal _takenDose;
  late TextEditingController _wastedAmountController;
  late Decimal _wastedAmount;
  List<Placement> _selectedPlacements = [];
  List<Placement> _orderedPlacements = [];
  bool _hasInitializedSide = false;
  SupplyItem? _selectedSupplyItem;
  List<ConsumableSupplyItem> _selectedConsumables = [];
  bool _hasInitializedSupplyItem = false;
  DeadSpaceChoice? _pickedDeadSpaceChoice;
  Decimal? _customDeadSpace;
  late TextEditingController _notesController;
  bool _isTaken = false;
  InjectionType? _injectionType;
  bool _hasInitializedInjectionType = false;

  String? get _takenDoseError =>
      MedicationIntake.validateDose(_takenDoseController.text);

  String? get _wastedAmountError =>
      MedicationIntake.validateWastedAmount(_wastedAmountController.text);

  bool get _isFormValid => _takenDoseError == null;

  Decimal? get _deadSpaceFromConsumables =>
      MedicationIntakeManager.deadSpaceFromConsumables(_selectedConsumables);

  DeadSpaceChoice get _deadSpaceChoice =>
      _pickedDeadSpaceChoice ??
      (_deadSpaceFromConsumables != null
          ? DeadSpaceChoice.deduced
          : DeadSpaceChoice.none);

  Decimal? get _deadSpace => DeadSpacePicker.valueOf(
        _deadSpaceChoice,
        consumableValue: _deadSpaceFromConsumables,
        customValue: _customDeadSpace,
      );

  void _takeIntake(
    MedicationIntakeProvider medicationIntakeProvider,
    SupplyItemProvider supplyItemProvider,
    PreferencesService preferencesService,
  ) async {
    if (!_isFormValid || !mounted || _isTaken) return;

    final String? notes =
        _notesController.text.isEmpty ? null : _notesController.text;
    final bool isInjection =
        widget.schedule.administrationRoute == AdministrationRoute.injection;

    MedicationIntakeManager(
            medicationIntakeProvider, supplyItemProvider, preferencesService)
        .takeMedication(
      takenDose: _takenDose,
      scheduledTime: widget.scheduledTime,
      takenDateTime: _takenDate.toUtc(),
      medicationItem: _selectedSupplyItem is MedicationSupplyItem
          ? _selectedSupplyItem as MedicationSupplyItem
          : null,
      consumableItems: _selectedConsumables,
      schedule: widget.schedule,
      placements: _selectedPlacements,
      deadSpace: isInjection ? _deadSpace : null,
      deadSpaceChoice: isInjection ? _deadSpaceChoice : DeadSpaceChoice.none,
      notes: notes,
      wastedAmount: _wastedAmount,
      injectionType: _injectionType,
    );

    setState(() {
      _isTaken = true;
    });

    HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 120));
    HapticFeedback.lightImpact();

    await Future.delayed(const Duration(milliseconds: 880));

    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    Navigator.of(context).pop();
  }

  void _onPlacementChanged(List<Placement> placements) {
    setState(() {
      _selectedPlacements = placements;
    });
  }

  void _onTakenDateChanged(DateTime date) {
    setState(() {
      _takenDate = date;
    });
  }

  void _onTakenDoseChanged() {
    final takenDose = _takenDoseController.text.toDecimalOrNull;

    if (takenDose != null) {
      setState(() {
        _takenDose = takenDose;
      });
    }
  }

  void _onWastedAmountChanged() {
    final wasted = _wastedAmountController.text.toDecimalOrNull;

    if (wasted != null) {
      setState(() {
        _wastedAmount = wasted;
      });
    } else {
      setState(() {});
    }
  }

  void _onDeadSpaceChanged(DeadSpaceChoice choice, Decimal? customValue) {
    setState(() {
      _pickedDeadSpaceChoice = choice;
      _customDeadSpace = customValue;
    });
  }

  void _onInjectionTypeChanged(InjectionType type) {
    setState(() {
      _injectionType = type;
    });
  }

  void _refresh() => setState(() {});

  @override
  void initState() {
    super.initState();
    _takenDate = clock.now();
    _takenDose = widget.schedule.dose;
    _wastedAmount = Decimal.zero;
    _takenDoseController =
        TextEditingController(text: widget.schedule.dose.toString());
    _wastedAmountController = TextEditingController(text: '0');
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _takenDoseController.dispose();
    _wastedAmountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AdministrationRoute route = widget.schedule.administrationRoute;
    final bool isInjection = route == AdministrationRoute.injection;
    final bool usesPlacements = route.usesPlacements;

    return Consumer3<MedicationIntakeProvider, SupplyItemProvider,
        PreferencesService>(
      builder: (context, medicationIntakeProvider, supplyItemProvider,
          preferencesService, child) {
        final bool isLoading =
            medicationIntakeProvider.isLoading || supplyItemProvider.isLoading;

        if (!isLoading && !_hasInitializedSide && usesPlacements) {
          _orderedPlacements = MedicationIntakeManager(
            medicationIntakeProvider,
            supplyItemProvider,
            preferencesService,
          ).getOrderedPlacements(scheduleId: widget.schedule.id);
          if (_orderedPlacements.isNotEmpty) {
            _selectedPlacements = [_orderedPlacements.first];
          }
          _hasInitializedSide = true;
        }

        if (!isLoading && !_hasInitializedSupplyItem) {
          final manager = MedicationIntakeManager(
              medicationIntakeProvider, supplyItemProvider, preferencesService);
          _selectedSupplyItem =
              manager.suggestMedicationItem(schedule: widget.schedule);
          _selectedConsumables =
              manager.suggestConsumableItems(schedule: widget.schedule);
          if (manager.suggestDeadSpaceChoice(scheduleId: widget.schedule.id)
              case (:final choice, :final deadSpace)) {
            _pickedDeadSpaceChoice = choice;
            if (choice == DeadSpaceChoice.custom) _customDeadSpace = deadSpace;
          }
          _hasInitializedSupplyItem = true;
        }

        final supplyItemOptions = supplyItemProvider.getItemsForMedication(
          widget.schedule.molecule,
          widget.schedule.administrationRoute,
          widget.schedule.ester,
        );

        if (_selectedSupplyItem != null) {
          final selectedId = _selectedSupplyItem!.id;
          _selectedSupplyItem = supplyItemOptions
              .cast<SupplyItem?>()
              .firstWhere((item) => item?.id == selectedId, orElse: () => null);
        }

        if (!isLoading && !_hasInitializedInjectionType) {
          final manager = MedicationIntakeManager(
              medicationIntakeProvider, supplyItemProvider, preferencesService);
          _injectionType =
              manager.suggestInjectionType(scheduleId: widget.schedule.id);
          _hasInitializedInjectionType = true;
        }

        return ModelForm(
          title: t.takeMedication(scheduleName: widget.schedule.name),
          avatar: widget.schedule.administrationRoute.icon,
          submitButtonLabel: _isTaken ? t.intakeRecorded : t.takeIntake,
          submitButtonIcon: _isTaken ? Symbols.check_circle_rounded : null,
          submitButtonKey: const ValueKey('takeIntakeSubmit'),
          isFormValid: _isFormValid,
          saveChanges: (!isLoading && _isFormValid && !_isTaken)
              ? () => _takeIntake(medicationIntakeProvider, supplyItemProvider,
                  preferencesService)
              : () {},
          fields: [
            FormDateTimeField(
              label: t.date,
              datetime: _takenDate,
              onChanged: _onTakenDateChanged,
            ),
            FormTextField(
                controller: _takenDoseController,
                label: t.takenAmount,
                onChanged: _onTakenDoseChanged,
                inputType: TextInputType.numberWithOptions(decimal: true),
                suffixText: widget.schedule.molecule
                    .localizedUnit(widget.schedule.dosingBasis),
                errorText: _takenDoseError,
                regexFormatter: RegexPatterns.floatNumber),
            if (_selectedSupplyItem case final MedicationSupplyItem supplyItem)
              FormInfoText(
                infoText: supplyItem.localizedSupplyAmount(_takenDose),
              ),
            FormSpacer(),
            if (usesPlacements && _orderedPlacements.isNotEmpty)
              PlacementPicker(
                options: _orderedPlacements,
                selected: _selectedPlacements,
                onChanged: _onPlacementChanged,
              ),
            if (isInjection)
              InjectionTypePicker(
                value: _injectionType ?? InjectionType.intramuscular,
                onChanged: _onInjectionTypeChanged,
              ),
            if (isInjection ||
                (usesPlacements && _orderedPlacements.isNotEmpty))
              FormSpacer(),
            IntakeSupplyPicker(
              medicationItem: _selectedSupplyItem is MedicationSupplyItem
                  ? _selectedSupplyItem as MedicationSupplyItem
                  : null,
              consumables: _selectedConsumables,
              medicationOptions: supplyItemOptions,
              consumableOptions: supplyItemProvider.consumableItems,
              onRemoveMedication: () =>
                  setState(() => _selectedSupplyItem = null),
              onRemoveConsumableAt: (index) => setState(() {
                final list = [..._selectedConsumables]..removeAt(index);
                _selectedConsumables = list;
              }),
              onAddMedication: (item) =>
                  setState(() => _selectedSupplyItem = item),
              onAddConsumable: (consumable) => setState(() =>
                  _selectedConsumables = [..._selectedConsumables, consumable]),
            ),
            FormSpacer(),
            if (isInjection) ...[
              FormTextField(
                  controller: _wastedAmountController,
                  label: t.wastedAmount,
                  onChanged: _onWastedAmountChanged,
                  inputType: TextInputType.numberWithOptions(decimal: true),
                  suffixText: t.milliliters,
                  errorText: _wastedAmountError,
                  regexFormatter: RegexPatterns.floatNumber),
              DeadSpacePicker(
                choice: _deadSpaceChoice,
                value: _deadSpace,
                deducedValue: _deadSpaceFromConsumables,
                customValue: _customDeadSpace,
                onChanged: _onDeadSpaceChanged,
              ),
              FormSpacer(),
            ],
            FormTextField(
              controller: _notesController,
              label: t.notes,
              onChanged: _refresh,
              inputType: TextInputType.multiline,
              multiline: true,
            )
          ],
        );
      },
    );
  }
}
