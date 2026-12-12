// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
// SPDX-FileContributor: minipps
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/model/medication_intake.dart';
import 'package:mona/data/providers/medication_intake_provider.dart';
import 'package:mona/data/providers/today_provider.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/i18n/helpers/medication_intake_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/intakes/edit_intake_page.dart';
import 'package:mona/ui/views/intakes/hrt_counter_card.dart';
import 'package:mona/ui/widgets/main_page_wrapper.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';
import 'package:mona/util/hrt_duration.dart';
import 'package:provider/provider.dart';

class IntakesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    context.watch<TodayProvider>(); // needed for the hrt counter widget
    final preferencesService = context.watch<PreferencesService>();

    return Consumer<MedicationIntakeProvider>(
      builder: (context, medicationIntakeProvider, child) {
        final firstDate = preferencesService.hrtStartDate ??
            medicationIntakeProvider.firstTakenLocalDate;
        final intakes = medicationIntakeProvider.takenIntakesSortedDesc;

        return MainPageWrapper(
          isLoading: medicationIntakeProvider.isLoading,
          isEmpty: medicationIntakeProvider.takenIntakes.isEmpty,
          emptyMessage: t.empty_intakes,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: pagePadding,
                  child: HrtCounterCard(
                    enabled: preferencesService.hrtCounterEnabled,
                    duration:
                        firstDate == null ? null : hrtDurationSince(firstDate),
                    intakeCount: medicationIntakeProvider.takenIntakes.length,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: 8),
              ),
              SliverM3ESegmentedList(
                key: const ValueKey('intakesList'),
                margin: pagePadding,
                padding: EdgeInsets.zero,
                color: Theme.of(context).colorScheme.surface,
                itemCount: intakes.length,
                itemBuilder: (context, index) {
                  return _buildIntakeTile(
                      context, intakes[index], medicationIntakeProvider);
                },
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: borderPadding),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildIntakeTile(BuildContext context, MedicationIntake intake,
      MedicationIntakeProvider medicationIntakeProvider) {
    final locale = context.intlLanguageTag;
    final dateText =
        DateFormat.yMMMd(locale).format(intake.takenLocalDateTime!);

    return TappableListTile(
      title: dateText,
      subtitle: intake.localizedSummary,
      leading: Icon(
        intake.administrationRoute.icon,
      ),
      trailing: intake.notes != null ? Icon(Symbols.notes_rounded) : null,
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => EditIntakePage(intake),
            fullscreenDialog: true,
          ),
        );
      },
    );
  }
}
