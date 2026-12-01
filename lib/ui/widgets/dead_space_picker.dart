// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/dead_space.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/i18n/helpers/dead_space_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/widgets/number_input_dialog.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';

class DeadSpacePicker extends StatelessWidget {
  final DeadSpace? deadSpace;
  final ValueChanged<DeadSpace?> onChanged;

  const DeadSpacePicker({
    super.key,
    required this.deadSpace,
    required this.onChanged,
  });

  String _withUnit(Decimal value) => '$value ${t.microliters}';

  IconData _iconOf(DeadSpace deadSpace) => switch (deadSpace) {
        PresetDeadSpace() => Symbols.syringe_rounded,
        CustomDeadSpace() => Symbols.edit_rounded,
      };

  Future<void> _openCustomDialog(BuildContext context) async {
    final value = await showDialog<Decimal>(
      context: context,
      builder: (_) => NumberInputDialog(
        title: t.enterDeadSpace,
        suffix: t.microliters,
        initialValue: deadSpace?.value,
        validator: MedicationIntake.validateDeadSpace,
      ),
    );
    if (value != null) onChanged(CustomDeadSpace(value));
  }

  Future<void> _openChoiceSheet(BuildContext context) {
    void select(BuildContext sheetContext, VoidCallback action) {
      Navigator.of(sheetContext).pop();
      action();
    }

    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final preset in DeadSpacePreset.values)
              ListTile(
                leading: const Icon(Symbols.syringe_rounded),
                title: Text(preset.localizedName),
                subtitle: Text(_withUnit(preset.value)),
                trailing: deadSpace == PresetDeadSpace(preset)
                    ? const Icon(Symbols.check_rounded)
                    : null,
                onTap: () => select(
                    sheetContext, () => onChanged(PresetDeadSpace(preset))),
              ),
            ListTile(
              leading: const Icon(Symbols.edit_rounded),
              title: Text(t.deadSpaceCustom),
              subtitle: Text(t.enterDeadSpace),
              trailing: deadSpace is CustomDeadSpace
                  ? const Icon(Symbols.check_rounded)
                  : null,
              onTap: () =>
                  select(sheetContext, () => _openCustomDialog(context)),
            ),
            if (deadSpace != null)
              ListTile(
                leading: const Icon(Symbols.clear_rounded),
                title: Text(t.clear),
                onTap: () => select(sheetContext, () => onChanged(null)),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deadSpace = this.deadSpace;
    return TappableListTile(
      key: const ValueKey('deadSpacePicker'),
      leading: deadSpace == null ? Icon(Symbols.add_rounded) : null,
      title: deadSpace == null ? t.addDeadSpace : t.deadSpace,
      subtitle: deadSpace == null
          ? null
          : '${deadSpace.localizedName} • ${_withUnit(deadSpace.value)}',
      trailing: deadSpace == null ? null : Icon(_iconOf(deadSpace)),
      onTap: () => _openChoiceSheet(context),
    );
  }
}
