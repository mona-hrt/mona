// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/controllers/medication_intake_manager.dart';
import 'package:mona/data/model/consumable_supply_item.dart';
import 'package:mona/data/model/dead_space_choice.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/i18n/helpers/dead_space_choice_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/widgets/number_input_dialog.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';

class DeadSpaceSelection {
  final DeadSpaceChoice choice;
  final Decimal? value; // μL

  const DeadSpaceSelection({
    this.choice = DeadSpaceChoice.none,
    this.value,
  });

  DeadSpaceSelection.pick(
    this.choice, {
    List<ConsumableSupplyItem> consumables = const [],
    Decimal? customValue,
  }) : value = switch (choice) {
          DeadSpaceChoice.deduced =>
            MedicationIntakeManager.deadSpaceFromConsumables(consumables),
          DeadSpaceChoice.custom => customValue,
          _ => choice.presetValue,
        };

  DeadSpaceSelection updateWithConsumables(
          List<ConsumableSupplyItem> consumables) =>
      choice == DeadSpaceChoice.deduced
          ? DeadSpaceSelection.pick(choice, consumables: consumables)
          : this;
}

class DeadSpacePicker extends StatelessWidget {
  final DeadSpaceSelection selection;
  final List<ConsumableSupplyItem> consumables;
  final ValueChanged<DeadSpaceSelection> onChanged;

  const DeadSpacePicker({
    super.key,
    required this.selection,
    required this.consumables,
    required this.onChanged,
  });

  Decimal? get _deducedValue =>
      MedicationIntakeManager.deadSpaceFromConsumables(consumables);

  bool get _isEmpty => selection.choice == DeadSpaceChoice.none;

  String _withUnit(Decimal value) => '$value ${t.microliters}';

  IconData _iconOf(DeadSpaceChoice choice) => switch (choice) {
        DeadSpaceChoice.deduced => Symbols.auto_awesome_rounded,
        DeadSpaceChoice.custom => Symbols.edit_rounded,
        _ => Symbols.syringe_rounded,
      };

  String _optionSubtitle(DeadSpaceChoice option) => switch (option) {
        DeadSpaceChoice.deduced =>
          '${t.deadSpaceDeducedFromItems} • ${_withUnit(_deducedValue!)}',
        DeadSpaceChoice.custom => t.enterDeadSpace,
        _ => _withUnit(option.presetValue!),
      };

  String get _subtitle => switch (selection.value) {
        final value? =>
          '${selection.choice.localizedName} • ${_withUnit(value)}',
        null => selection.choice.localizedName,
      };

  Future<void> _openChoiceSheet(BuildContext context) async {
    final selected = await showModalBottomSheet<DeadSpaceChoice>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final option in DeadSpaceChoice.values)
              if (option != DeadSpaceChoice.none &&
                  (option != DeadSpaceChoice.deduced || _deducedValue != null))
                ListTile(
                  leading: Icon(_iconOf(option)),
                  title: Text(option.localizedName),
                  subtitle: Text(_optionSubtitle(option)),
                  trailing: option == selection.choice
                      ? const Icon(Symbols.check_rounded)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(option),
                ),
            if (!_isEmpty)
              ListTile(
                leading: const Icon(Symbols.clear_rounded),
                title: Text(t.clear),
                onTap: () =>
                    Navigator.of(sheetContext).pop(DeadSpaceChoice.none),
              ),
          ],
        ),
      ),
    );

    if (selected == null || !context.mounted) return;

    if (selected != DeadSpaceChoice.custom) {
      onChanged(DeadSpaceSelection.pick(selected, consumables: consumables));
      return;
    }

    final value = await showDialog<Decimal>(
      context: context,
      builder: (_) => NumberInputDialog(
        title: t.enterDeadSpace,
        suffix: t.microliters,
        initialValue: selection.value,
        validator: MedicationIntake.validateDeadSpace,
      ),
    );
    if (value != null) {
      onChanged(
          DeadSpaceSelection.pick(DeadSpaceChoice.custom, customValue: value));
    }
  }

  @override
  Widget build(BuildContext context) {
    return TappableListTile(
      key: const ValueKey('deadSpacePicker'),
      leading: _isEmpty ? Icon(Symbols.add_rounded) : null,
      title: _isEmpty ? t.addDeadSpace : t.deadSpace,
      subtitle: _isEmpty ? null : _subtitle,
      trailing: _isEmpty ? null : Icon(_iconOf(selection.choice)),
      onTap: () => _openChoiceSheet(context),
    );
  }
}
