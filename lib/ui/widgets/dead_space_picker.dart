// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/dead_space_choice.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/i18n/helpers/dead_space_choice_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/widgets/number_input_dialog.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';

class DeadSpacePicker extends StatelessWidget {
  final DeadSpaceChoice choice;
  final Decimal? value;
  final Decimal? deducedValue;
  final Decimal? customValue;
  final void Function(DeadSpaceChoice choice, Decimal? customValue) onChanged;

  const DeadSpacePicker({
    super.key,
    required this.choice,
    required this.value,
    required this.deducedValue,
    required this.customValue,
    required this.onChanged,
  });

  static Decimal? valueOf(
    DeadSpaceChoice choice, {
    required Decimal? consumableValue,
    required Decimal? customValue,
  }) =>
      switch (choice) {
        DeadSpaceChoice.deduced => consumableValue,
        DeadSpaceChoice.custom => customValue,
        _ => choice.presetValue,
      };

  String _withUnit(Decimal value) => '$value ${t.microliters}';

  String _optionSubtitle(DeadSpaceChoice option) => switch (option) {
        DeadSpaceChoice.deduced => _withUnit(deducedValue!),
        DeadSpaceChoice.none => _withUnit(Decimal.zero),
        DeadSpaceChoice.custom => t.enterDeadSpace,
        _ => _withUnit(option.presetValue!),
      };

  String get _subtitle => switch (value) {
        final value? when choice != DeadSpaceChoice.none =>
          '${choice.localizedName} • ${_withUnit(value)}',
        _ => choice.localizedName,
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
              if (option != DeadSpaceChoice.deduced || deducedValue != null)
                ListTile(
                  title: Text(option.localizedName),
                  subtitle: Text(_optionSubtitle(option)),
                  trailing: option == choice
                      ? const Icon(Symbols.check_rounded)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(option),
                ),
          ],
        ),
      ),
    );

    if (selected == null || !context.mounted) return;

    if (selected != DeadSpaceChoice.custom) {
      onChanged(selected, customValue);
      return;
    }

    final value = await showDialog<Decimal>(
      context: context,
      builder: (_) => NumberInputDialog(
        title: t.enterDeadSpace,
        suffix: t.microliters,
        initialValue: customValue,
        validator: MedicationIntake.validateDeadSpace,
      ),
    );
    if (value != null) onChanged(DeadSpaceChoice.custom, value);
  }

  @override
  Widget build(BuildContext context) {
    return M3ESegmentedColumn(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.symmetric(vertical: 8),
      children: [
        TappableListTile(
          key: const ValueKey('deadSpacePicker'),
          title: t.deadSpace,
          subtitle: _subtitle,
          trailing: const Icon(Symbols.edit_rounded),
          onTap: () => _openChoiceSheet(context),
        ),
      ],
    );
  }
}
