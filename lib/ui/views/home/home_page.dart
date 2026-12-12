// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/controllers/slots_builder.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/intake_slot.dart';
import 'package:mona/data/providers/intake_time_provider.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/data/providers/today_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/home/intake_tile.dart';
import 'package:mona/ui/views/home/split_by_day.dart';
import 'package:mona/ui/widgets/main_page_wrapper.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<TodayProvider>(); // needed for the titles and intake cards
    context.watch<IntakeTimeProvider>(); // needed for the daily intake cards
    final scheduleProvider = context.watch<MedicationScheduleProvider>();
    final intakeProvider = context.watch<MedicationIntakeProvider>();

    final occurrences = splitByDay(
      SlotsBuilder(intakeProvider, scheduleProvider).intakeSlots(),
      scheduleOrder: scheduleProvider.schedules.map((s) => s.id).toList(),
    );

    return MainPageWrapper(
      isLoading: (scheduleProvider.isLoading || intakeProvider.isLoading),
      isEmpty: scheduleProvider.schedules.isEmpty,
      emptyMessage: t.empty_home,
      child: SingleChildScrollView(
        child: Padding(
          padding: pagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle(_todayTitle(context)),
              if (occurrences.today.isEmpty)
                _NoIntakesDueCard()
              else
                _IntakeCardList(occurrences.today),
              if (occurrences.asNeeded.isNotEmpty) ...[
                _SectionTitle(t.asNeeded),
                _IntakeCardList(occurrences.asNeeded),
              ],
              if (occurrences.upcoming.isNotEmpty) ...[
                _SectionTitle(t.upcoming),
                _IntakeCardList(occurrences.upcoming),
              ],
              const SizedBox(height: borderPadding),
            ],
          ),
        ),
      ),
    );
  }

  String _todayTitle(BuildContext context) {
    final formatted =
        Date.today().format(DateFormat.MMMMEEEEd(context.intlLanguageTag));
    return formatted.replaceRange(
        0, 1, formatted.substring(0, 1).toUpperCase());
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: contentInset, vertical: 8),
      child: Text(text, style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}

class _IntakeCardList extends StatelessWidget {
  const _IntakeCardList(this.occurrences);

  final List<IntakeSlot> occurrences;

  @override
  Widget build(BuildContext context) {
    return M3ESegmentedColumn(
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: Theme.of(context).colorScheme.surface,
      children: occurrences.map(IntakeTile.new).toList(),
    );
  }
}

class _NoIntakesDueCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return M3ESegmentedColumn(
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: theme.colorScheme.surface,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: theme.colorScheme.tertiaryContainer,
            child: Icon(
              Symbols.check_rounded,
              color: theme.colorScheme.onTertiaryContainer,
            ),
          ),
          title: Text(t.allDone, style: theme.textTheme.titleMedium),
          subtitle: Text(t.noIntakesDue),
        ),
      ],
    );
  }
}
