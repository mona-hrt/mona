// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/medication_supply_item.dart';
import 'package:mona/data/model/supply_item.dart';
import 'package:mona/data/providers/supply_item_provider.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/extensions/consumable_type_icon.dart';
import 'package:mona/ui/widgets/dialogs.dart';
import 'package:mona/ui/widgets/dropdowns/needle_type_dropdown.dart';
import 'package:mona/ui/widgets/dropdowns/syringe_type_dropdown.dart';
import 'package:mona/ui/widgets/forms/form_dropdown_field.dart';
import 'package:mona/ui/widgets/forms/form_text_field.dart';
import 'package:mona/ui/widgets/forms/model_form.dart';
import 'package:mona/util/regex_patterns.dart';
import 'package:mona/util/string_parsing.dart';
import 'package:provider/provider.dart';

class EditItemPage extends StatefulWidget {
  final ConsumableSupplyItem item;

  EditItemPage({required this.item});

  @override
  State<EditItemPage> createState() => _EditItemPageState();
}

class _EditItemPageState extends State<EditItemPage> {
  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late SupplyItemProvider _supplyItemProvider;
  SyringeType? _syringeType;
  NeedleType? _needleType;

  String? get _nameError => SupplyItem.validateName(_nameController.text);

  String? get _amountError =>
      MedicationSupplyItem.validateTotalAmount(_amountController.text);

  bool get _isFormValid => _nameError == null && _amountError == null;

  void _refresh() => setState(() {});

  void _saveChanges() {
    if (!_isFormValid) return;
    if (!mounted) return;

    final name = _nameController.text;
    final amount = _amountController.text.toDecimal;

    // TODO split into total and used fields
    final updatedBoxes = [
      widget.item.boxes.single.copyWith(
        total: amount,
      )
    ];

    final updatedItem = switch (widget.item) {
      final Syringe item => item.copyWith(
          name: name, boxes: updatedBoxes, syringeType: _syringeType),
      final Needle item =>
        item.copyWith(name: name, boxes: updatedBoxes, needleType: _needleType),
      final OtherSupplyItem item =>
        item.copyWith(name: name, boxes: updatedBoxes),
    };
    _supplyItemProvider.updateItem(updatedItem);

    Navigator.of(context).pop();
  }

  Future<void> _confirmDelete() async {
    final confirmed = await Dialogs.confirmDeleteDialog(
      context: context,
      title: t.deleteItem(name: widget.item.name),
    );

    if (confirmed == true) {
      if (!mounted) return;
      _supplyItemProvider.deleteItem(widget.item);
      Navigator.of(context).pop();
    }
  }

  @override
  void initState() {
    super.initState();
    _amountController =
        TextEditingController(text: widget.item.totalAmount.toString());
    _nameController = TextEditingController(text: widget.item.name);
    _supplyItemProvider =
        Provider.of<SupplyItemProvider>(context, listen: false);
    final item = widget.item;
    if (item is Syringe) _syringeType = item.syringeType;
    if (item is Needle) _needleType = item.needleType;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModelForm(
      title: t.editItem,
      avatar: widget.item.icon,
      submitButtonLabel: t.save,
      submitButtonKey: const ValueKey('editConsumableItemSave'),
      deleteButtonKey: const ValueKey('editConsumableItemDelete'),
      isFormValid: _isFormValid,
      saveChanges: _saveChanges,
      onDelete: _confirmDelete,
      fields: [
        FormTextField(
          controller: _nameController,
          label: t.name,
          fieldKey: const ValueKey('editConsumableItemName'),
          onChanged: _refresh,
          inputType: TextInputType.text,
          errorText: _nameError,
        ),
        if (widget.item is Syringe)
          FormDropdownField<SyringeType?>(
            value: _syringeType,
            items: syringeTypeDropdownMenuItems(),
            onChanged: (value) => setState(() => _syringeType = value),
            label: t.syringeType,
          ),
        if (widget.item is Needle)
          FormDropdownField<NeedleType?>(
            value: _needleType,
            items: needleTypeDropdownMenuItems(),
            onChanged: (value) => setState(() => _needleType = value),
            label: t.needleType,
          ),
        FormTextField(
            controller: _amountController,
            label: t.amount,
            onChanged: _refresh,
            inputType: TextInputType.numberWithOptions(decimal: true),
            errorText: _amountError,
            regexFormatter: RegexPatterns.floatNumber),
      ],
    );
  }
}
