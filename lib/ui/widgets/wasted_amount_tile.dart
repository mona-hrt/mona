// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/widgets/number_input_dialog.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';

class WastedAmountTile extends StatelessWidget {
  final Decimal value;
  final ValueChanged<Decimal> onChanged;

  const WastedAmountTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  bool get _isEmpty => value == Decimal.zero;

  Future<void> _openDialog(BuildContext context) async {
    final newValue = await showDialog<Decimal>(
      context: context,
      builder: (_) => NumberInputDialog(
        title: t.wastedAmount,
        suffix: t.milliliters,
        initialValue: _isEmpty ? null : value,
        validator: MedicationIntake.validateWastedAmount,
        allowEmpty: true,
      ),
    );
    if (newValue != null) onChanged(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return TappableListTile(
      leading: _isEmpty ? Icon(Symbols.add_rounded) : null,
      title: _isEmpty ? t.addWastedAmount : t.wastedAmount,
      subtitle: _isEmpty ? null : '$value ${t.milliliters}',
      trailing: _isEmpty ? null : Icon(Symbols.edit_rounded),
      onTap: () => _openDialog(context),
    );
  }
}
