// SPDX-FileCopyrightText: 2026 Thomas "Seremptos"
// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Frozzie "Frozzie89"
// SPDX-FileContributor: Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:clock/clock.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:mona/controllers/medication_intake_manager.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/dead_space.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/injection_type.dart';
import 'package:mona/data/model/medication_intake.dart';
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
import 'package:mona/ui/widgets/dialogs.dart';
import 'package:mona/ui/widgets/dropdowns/ester_dropdown.dart';
import 'package:mona/ui/widgets/forms/form_datetime_field.dart';
import 'package:mona/ui/widgets/forms/form_dropdown_field.dart';
import 'package:mona/ui/widgets/forms/form_info_text.dart';
import 'package:mona/ui/widgets/forms/form_spacer.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/ui/widgets/forms/model_form.dart';
import 'package:mona/ui/widgets/injection_type_picker.dart';
import 'package:mona/ui/widgets/intake_supply_picker.dart';
import 'package:mona/ui/widgets/placement_picker.dart';
import 'package:mona/ui/widgets/wasted_amount_tile.dart';
import 'package:mona/util/regex_patterns.dart';
import 'package:mona/util/string_parsing.dart';
import 'package:provider/provider.dart';

class EditIntakePage extends StatefulWidget {
  final MedicationIntake intake;

  const EditIntakePage(this.intake, {super.key});

  @override
  State<EditIntakePage> createState() => _EditIntakePageState();
}

class _EditIntakePageState extends State<EditIntakePage> {
  late DateTime _takenDate;
  bool _takenDateChanged = false;
  late TextEditingController _takenDoseController;
  late Decimal _takenDose;
  late Decimal _wastedAmount; // in mL
  DeadSpace? _deadSpace;
  Ester? _ester;
  List<Placement> _selectedPlacements = [];
  bool _hasInitializedSide = false;
  SupplyItem? _selectedSupplyItem;
  List<ConsumableSupplyItem> _selectedConsumables = [];
  bool _hasInitializedSupplyItem = false;
  late TextEditingController _notesController;
  InjectionType? _injectionType;

  bool get _useEsterField =>
      requiresEster(widget.intake.molecule, widget.intake.administrationRoute);

  String? get _takenDoseError =>
      MedicationIntake.validateDose(_takenDoseController.text);

  String? get _esterError => MedicationIntake.esterValidator(
      widget.intake.molecule, widget.intake.administrationRoute)(_ester);

  bool get _isFormValid => _takenDoseError == null && _esterError == null;

  bool get _isInjection =>
      widget.intake.administrationRoute == AdministrationRoute.injection;

  bool get _usesPlacements => widget.intake.administrationRoute.usesPlacements;

  void _editIntake(
    MedicationIntakeProvider medicationIntakeProvider,
    SupplyItemProvider supplyItemProvider,
    PreferencesService preferencesService,
    MedicationIntake intake,
  ) async {
    if (!_isFormValid) return;
    if (!mounted) return;

    String timezoneIdentifier = intake.takenTimeZone!;
    if (_takenDateChanged) {
      final TimezoneInfo timezone = await FlutterTimezone.getLocalTimezone();
      timezoneIdentifier = timezone.identifier;
    }

    final String? notes =
        _notesController.text.isEmpty ? null : _notesController.text;

    await MedicationIntakeManager(
            medicationIntakeProvider, supplyItemProvider, preferencesService)
        .editIntake(intake,
            takenDose: _takenDose,
            wastedAmount: _wastedAmount,
            deadSpace: _deadSpace,
            takenDateTime: _takenDate.toUtc(),
            takenTimeZone: timezoneIdentifier,
            placements: _selectedPlacements,
            medicationItem: _selectedSupplyItem is MedicationSupplyItem
                ? _selectedSupplyItem as MedicationSupplyItem
                : null,
            consumableItems: _selectedConsumables,
            injectionType: _injectionType,
            notes: notes,
            ester: _ester);

    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    Navigator.of(context).pop();
  }

  void _deleteIntake(
    MedicationIntakeProvider medicationIntakeProvider,
    SupplyItemProvider supplyItemProvider,
    PreferencesService preferencesService,
    MedicationIntake intake,
  ) async {
    if (!mounted) return;
    MedicationIntakeManager(
            medicationIntakeProvider, supplyItemProvider, preferencesService)
        .deleteIntake(intake);
    if (ModalRoute.of(context)?.isCurrent != true) return;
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
      _takenDateChanged = true;
    });
  }

  void _onEsterChanged(Ester? ester) {
    if (ester != null) {
      setState(() {
        _ester = injectionEsters(widget.intake.molecule).contains(ester)
            ? ester
            : null;
      });
    }
  }

  void _onTakenDoseChanged() {
    final takenDose = _takenDoseController.text.toDecimalOrNull;

    if (takenDose != null) {
      setState(() {
        _takenDose = takenDose;
      });
    } else {
      setState(() {});
    }
  }

  void _onWastedAmountChanged(Decimal wastedAmount) {
    setState(() {
      _wastedAmount = wastedAmount;
    });
  }

  void _onDeadSpaceChanged(DeadSpace? deadSpace) {
    setState(() {
      _deadSpace = deadSpace;
    });
  }

  void _onConsumablesChanged(List<ConsumableSupplyItem> consumables) {
    setState(() {
      _selectedConsumables = consumables;
      _deadSpace = MedicationIntakeManager.updatedDeadSpaceWithConsumables(
          _deadSpace, consumables);
    });
  }

  void _onInjectionTypeChanged(InjectionType type) {
    setState(() {
      _injectionType = type;
    });
  }

  void _refresh() => setState(() {});

  Future<bool?> confirmDeleteIntake(BuildContext context) {
    return Dialogs.confirmDeleteDialog(context: context, title: t.deleteIntake);
  }

  @override
  void initState() {
    super.initState();
    _takenDate = widget.intake.takenDateTime?.toLocal() ?? clock.now();
    _takenDose = widget.intake.takenDose;
    _wastedAmount = widget.intake.wastedAmount ?? Decimal.zero;
    _deadSpace = widget.intake.deadSpace;
    _injectionType = widget.intake.injectionType;
    _takenDoseController = TextEditingController(text: _takenDose.toString());
    _notesController = TextEditingController(text: widget.intake.notes ?? '');
    _ester =
        injectionEsters(widget.intake.molecule).contains(widget.intake.ester)
            ? widget.intake.ester
            : null;
  }

  @override
  void dispose() {
    _takenDoseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<MedicationIntakeProvider, SupplyItemProvider,
        PreferencesService>(
      builder: (context, medicationIntakeProvider, supplyItemProvider,
          preferencesService, child) {
        final bool isLoading =
            medicationIntakeProvider.isLoading || supplyItemProvider.isLoading;

        if (!isLoading && !_hasInitializedSide && _usesPlacements) {
          _selectedPlacements = widget.intake.placements;
          _hasInitializedSide = true;
        }

        if (!isLoading && !_hasInitializedSupplyItem) {
          _selectedSupplyItem = supplyItemProvider
              .getItemById(widget.intake.medicationSupplyItemId);
          _selectedConsumables = supplyItemProvider
              .getItemsByIds(widget.intake.consumableSupplyItemIds)
              .whereType<ConsumableSupplyItem>()
              .toList();
          _hasInitializedSupplyItem = true;
        }

        final supplyItemOptions = supplyItemProvider.getItemsForMedication(
          widget.intake.molecule,
          widget.intake.administrationRoute,
          widget.intake.ester,
        );

        return ModelForm(
          title: t.editIntake,
          avatar: widget.intake.administrationRoute.icon,
          submitButtonLabel: t.save,
          submitButtonKey: const ValueKey('editIntakeSave'),
          deleteButtonKey: const ValueKey('editIntakeDelete'),
          isFormValid: _isFormValid,
          saveChanges: (!isLoading && _isFormValid)
              ? () => _editIntake(
                    medicationIntakeProvider,
                    supplyItemProvider,
                    preferencesService,
                    widget.intake,
                  )
              : () {},
          onDelete: () async {
            final confirmed = await confirmDeleteIntake(context);
            if (confirmed == false) return;
            _deleteIntake(
              medicationIntakeProvider,
              supplyItemProvider,
              preferencesService,
              widget.intake,
            );
          },
          fields: [
            FormDateTimeField(
              label: t.date,
              datetime: _takenDate,
              onChanged: _onTakenDateChanged,
            ),
            if (_useEsterField)
              FormDropdownField<Ester>(
                value: _ester,
                items: esterDropdownMenuItems(widget.intake.molecule),
                onChanged: _onEsterChanged,
                label: t.ester,
              ),
            FormTextField(
              controller: _takenDoseController,
              label: t.takenAmount,
              onChanged: _onTakenDoseChanged,
              inputType: TextInputType.numberWithOptions(decimal: true),
              suffixText: widget.intake.molecule
                  .localizedUnit(widget.intake.dosingBasis),
              errorText: _takenDoseError,
              regexFormatter: RegexPatterns.floatNumber,
            ),
            if (_selectedSupplyItem case final MedicationSupplyItem supplyItem)
              FormInfoText(
                infoText: supplyItem.localizedSupplyAmount(_takenDose),
              ),
            FormSpacer(),
            if (_usesPlacements && preferencesService.placementsList.isNotEmpty)
              PlacementPicker(
                options: preferencesService.placementsList,
                selected: _selectedPlacements,
                onChanged: _onPlacementChanged,
              ),
            if (_isInjection)
              InjectionTypePicker(
                value: _injectionType ?? InjectionType.intramuscular,
                onChanged: _onInjectionTypeChanged,
              ),
            if (_isInjection ||
                (_usesPlacements &&
                    preferencesService.placementsList.isNotEmpty))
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
              onRemoveConsumableAt: (index) => _onConsumablesChanged(
                  [..._selectedConsumables]..removeAt(index)),
              onAddMedication: (item) =>
                  setState(() => _selectedSupplyItem = item),
              onAddConsumable: (consumable) =>
                  _onConsumablesChanged([..._selectedConsumables, consumable]),
            ),
            FormSpacer(),
            if (_isInjection) ...[
              M3ESegmentedColumn(
                padding: EdgeInsets.zero,
                margin: EdgeInsets.symmetric(vertical: 8),
                children: [
                  DeadSpacePicker(
                    deadSpace: _deadSpace,
                    consumables: _selectedConsumables,
                    onChanged: _onDeadSpaceChanged,
                  ),
                  WastedAmountTile(
                    value: _wastedAmount,
                    onChanged: _onWastedAmountChanged,
                  ),
                ],
              ),
              FormSpacer(),
            ],
            FormTextField(
              controller: _notesController,
              label: t.notes,
              fieldKey: const ValueKey('editIntakeNotes'),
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
