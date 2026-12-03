// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:mona/data/model/placement.dart';
import 'package:mona/i18n/helpers/placement_l10n.dart';

class PlacementPicker extends StatelessWidget {
  final List<Placement> options;
  final List<Placement> selected;
  final ValueChanged<List<Placement>> onChanged;

  const PlacementPicker({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  void _toggle(Placement option) {
    List<Placement> newSelected;

    if (selected.contains(option)) {
      newSelected = selected.where((e) => e != option).toList();
    } else {
      newSelected = [...selected, option];
    }

    onChanged(newSelected);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Wrap(
            spacing: 8,
            alignment: WrapAlignment.center,
            children: options
                .map((option) => FilterChip(
                      label: Text(option.localizedName),
                      selected: selected.contains(option),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      onSelected: (s) => _toggle(option),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
