// SPDX-FileCopyrightText: 2026 minipps
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/widgets/switch_tile.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';
import 'package:provider/provider.dart';

class TimeOnHrtPage extends StatelessWidget {
  const TimeOnHrtPage({super.key});

  @override
  Widget build(BuildContext context) {
    final preferencesService = context.watch<PreferencesService>();
    final hrtStartDate = preferencesService.hrtStartDate;

    return Scaffold(
      appBar: AppBar(title: Text(t.HrtCounter)),
      body: ListView(
        padding: pagePadding +
            EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
        children: [
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              SwitchTile(
                title: t.HrtCounter,
                subtitle: t.HrtCounterDescription,
                value: preferencesService.hrtCounterEnabled,
                onChanged: (value) =>
                    preferencesService.setHrtCounterEnabled(value),
              ),
              TappableListTile(
                title: t.hrtStartDate,
                subtitle: hrtStartDate
                        ?.format(DateFormat.yMMMd(context.intlLanguageTag)) ??
                    t.hrtStartDateDefault,
                trailing: hrtStartDate == null
                    ? const Icon(Symbols.calendar_today_rounded)
                    : IconButton(
                        icon: const Icon(Symbols.close_rounded),
                        tooltip: t.clear,
                        onPressed: () =>
                            preferencesService.setHrtStartDate(null),
                      ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: (hrtStartDate ?? Date.today()).toDateTime(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );
                  if (picked == null) return;
                  await preferencesService.setHrtStartDate(Date(
                      year: picked.year, month: picked.month, day: picked.day));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
