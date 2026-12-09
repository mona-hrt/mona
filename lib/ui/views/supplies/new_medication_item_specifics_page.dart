// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: Frozzie "Frozzie89"
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/administration_route.dart';
import 'package:mona/data/model/delivery_form.dart';
import 'package:mona/data/model/dosing_basis.dart';
import 'package:mona/data/model/ester.dart';
import 'package:mona/data/model/medication_supply_item.dart';
import 'package:mona/data/model/molecule.dart';
import 'package:mona/data/model/supply_box.dart';
import 'package:mona/data/providers/supply_item_provider.dart';
import 'package:mona/i18n/helpers/supply_item_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/widgets/dosing_basis_field.dart';
import 'package:mona/ui/widgets/dropdowns/administration_route_dropdown.dart';
import 'package:mona/ui/widgets/dropdowns/delivery_form_dropdown.dart';
import 'package:mona/ui/widgets/dropdowns/ester_dropdown.dart';
import 'package:mona/ui/widgets/dropdowns/molecule_dropdown.dart';
import 'package:mona/ui/widgets/forms/form_dropdown_field.dart';
import 'package:mona/ui/widgets/forms/form_spacer.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/ui/widgets/forms/model_form.dart';
import 'package:mona/util/regex_patterns.dart';
import 'package:mona/util/string_parsing.dart';
import 'package:provider/provider.dart';

class NewMedicationItemSpecificsPage extends StatefulWidget {
  final String name;

  const NewMedicationItemSpecificsPage({super.key, required this.name});

  @override
  State<NewMedicationItemSpecificsPage> createState() =>
      _NewMedicationItemSpecificsPageState();
}

class _NewMedicationItemSpecificsPageState
    extends State<NewMedicationItemSpecificsPage> {
  late TextEditingController _totalAmountController;
  late TextEditingController _dosePerUnitController;
  Molecule? _molecule;
  AdministrationRoute? _administrationRoute;
  Ester? _ester;
  DeliveryForm? _deliveryForm;
  DosingBasis _dosingBasis = DosingBasis.mass;
  late PreferencesService _preferencesService;

  String? get _totalAmountError =>
      MedicationSupplyItem.validateTotalAmount(_totalAmountController.text);
  String? get _dosePerUnitError =>
      MedicationSupplyItem.validateDosePerUnit(_dosePerUnitController.text);
  String? get _moleculeError =>
      MedicationSupplyItem.validateMolecule(_molecule);
  String? get _administrationRouteError =>
      MedicationSupplyItem.validateAdministrationRoute(_administrationRoute);
  String? get _esterError {
    final validator =
        MedicationSupplyItem.esterValidator(_molecule, _administrationRoute);
    return validator(_ester);
  }

  String? get _unitLabel {
    final route = _administrationRoute;
    return route == null ? null : countUnitLabel(route, _deliveryForm, 1);
  }

  String get _dosePerUnitLabel {
    final route = _administrationRoute;
    return route == null
        ? t.concentration
        : dosePerUnitFieldLabel(route, _deliveryForm);
  }

  bool get _isFormValid =>
      _totalAmountError == null &&
      _dosePerUnitError == null &&
      _moleculeError == null &&
      _administrationRouteError == null &&
      _esterError == null;

  bool get _useEsterField =>
      _molecule == KnownMolecules.estradiol &&
      _administrationRoute == AdministrationRoute.injection;

  bool get _supportsReleaseRate {
    final molecule = _molecule;
    final route = _administrationRoute;
    return molecule != null &&
        route != null &&
        supportsReleaseRate(molecule, route);
  }

  void _onMoleculeChanged(Molecule? molecule) {
    if (molecule != null) {
      setState(() {
        _molecule = molecule;
        if (!_useEsterField) {
          _ester = null;
        }
        if (!_supportsReleaseRate) {
          _dosingBasis = DosingBasis.mass;
        }
      });
    }
  }

  void _onAdministrationRouteChanged(AdministrationRoute? administrationRoute) {
    if (administrationRoute != null) {
      setState(() {
        _administrationRoute = administrationRoute;
        if (administrationRoute == AdministrationRoute.gel) {
          _deliveryForm ??= DeliveryForm.pump;
        } else {
          _deliveryForm = null;
        }
        if (!_useEsterField) {
          _ester = null;
        }
        if (!_supportsReleaseRate) {
          _dosingBasis = DosingBasis.mass;
        }
      });
    }
  }

  void _onDosingBasisChanged(DosingBasis? dosingBasis) {
    if (dosingBasis != null) {
      setState(() {
        _dosingBasis = dosingBasis;
      });
    }
  }

  void _onEsterChanged(Ester? ester) {
    if (ester != null) {
      setState(() {
        _ester = ester;
      });
    }
  }

  void _onDeliveryFormChanged(DeliveryForm? deliveryForm) {
    if (deliveryForm != null) {
      setState(() {
        _deliveryForm = deliveryForm;
      });
    }
  }

  void _refresh() {
    setState(() {});
  }

  void _closeAll() {
    Navigator.of(context, rootNavigator: true).pop();
  }

  void _addItem() async {
    final totalAmount = _totalAmountController.text.toDecimal;
    final dosePerUnit = _dosePerUnitController.text.toDecimal;
    final totalDose = dosePerUnit * totalAmount;

    final item = MedicationSupplyItem(
      name: widget.name,
      boxes: [SupplyBox(total: totalDose)],
      dosePerUnit: dosePerUnit,
      molecule: _molecule!,
      administrationRoute: _administrationRoute!,
      ester: _ester,
      deliveryForm: _deliveryForm,
      dosingBasis: _dosingBasis,
    );
    final created =
        await Provider.of<SupplyItemProvider>(context, listen: false).add(item);

    if (!mounted) return;
    Navigator.of(context, rootNavigator: true).pop(created);
  }

  @override
  void initState() {
    super.initState();
    _preferencesService =
        Provider.of<PreferencesService>(context, listen: false);
    _totalAmountController = TextEditingController();
    _dosePerUnitController = TextEditingController();
  }

  @override
  void dispose() {
    _totalAmountController.dispose();
    _dosePerUnitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModelForm(
      title: widget.name,
      avatar: _administrationRoute?.icon ?? Symbols.medication_rounded,
      submitButtonLabel: t.add,
      submitButtonKey: const ValueKey('newMedicationItemAdd'),
      isFormValid: _isFormValid,
      saveChanges: _addItem,
      closeAll: _closeAll,
      fields: [
        FormDropdownField<Molecule>(
          value: _molecule,
          items: moleculeDropdownMenuItems(_preferencesService.allMolecules),
          onChanged: _onMoleculeChanged,
          label: t.molecule,
        ),
        FormDropdownField<AdministrationRoute>(
          value: _administrationRoute,
          items: administrationRouteDropdownMenuItems(),
          onChanged: _onAdministrationRouteChanged,
          label: t.adminRoute,
        ),
        if (_administrationRoute == AdministrationRoute.gel)
          FormDropdownField<DeliveryForm>(
            value: _deliveryForm,
            items: deliveryFormDropdownMenuItems(),
            onChanged: _onDeliveryFormChanged,
            label: t.deliveryForm,
          ),
        if (_useEsterField)
          FormDropdownField<Ester>(
            value: _ester,
            items: esterDropdownMenuItems(),
            onChanged: _onEsterChanged,
            label: t.ester,
          ),
        FormSpacer(),
        FormTextField(
          controller: _totalAmountController,
          label: t.totalAmount,
          fieldKey: const ValueKey('newMedicationItemTotalAmount'),
          onChanged: _refresh,
          inputType: TextInputType.numberWithOptions(decimal: true),
          suffixText: _unitLabel,
          regexFormatter: RegexPatterns.floatNumber,
        ),
        FormTextField(
          controller: _dosePerUnitController,
          label: _dosePerUnitLabel,
          fieldKey: const ValueKey('newMedicationItemConcentration'),
          onChanged: _refresh,
          inputType: TextInputType.numberWithOptions(decimal: true),
          suffixText: _molecule != null && _administrationRoute != null
              ? doseUnitLabel(
                  _molecule!,
                  _dosingBasis,
                  _administrationRoute!,
                  _deliveryForm,
                )
              : null,
          regexFormatter: RegexPatterns.floatNumber,
        ),
        if (_molecule != null && _administrationRoute != null)
          DosingBasisField(
            molecule: _molecule!,
            route: _administrationRoute!,
            value: _dosingBasis,
            onChanged: _onDosingBasisChanged,
          ),
      ],
    );
  }
}
