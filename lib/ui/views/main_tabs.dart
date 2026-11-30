// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Thomas "Seremptos"
//
// SPDX-License-Identifier: AGPL-3.0-only

// main_tabs.dart
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/ui/views/levels/blood_tests_page/blood_test_page.dart';
import 'package:mona/ui/views/levels/blood_tests_page/new_blood_test_page.dart';
import 'package:mona/ui/views/levels/levels_page/levels_page.dart';
import 'package:mona/ui/widgets/nested_navigator.dart';
import 'home/home_page.dart';
import 'home/settings/settings_page.dart';
import 'intakes/choose_schedule_page.dart';
import 'intakes/intakes_page.dart';
import 'main_tab_config.dart';
import 'supplies/new_item_page.dart';
import 'supplies/pharmacy_page.dart';

List<MainTabConfig> getMainTabs(BuildContext context) {
  return [
    MainTabConfig(
      title: t.nav_home,
      page: const HomePage(),
      icon: Symbols.home_rounded,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      buildActions: (context) => [
        IconButton(
          icon: const Icon(Symbols.settings_rounded),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => SettingsPage()),
            );
          },
        ),
      ],
    ),
    MainTabConfig(
      title: t.nav_intakes,
      page: IntakesPage(),
      icon: Symbols.event_rounded,
      navKey: const ValueKey('navTabIntakes'),
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      buildFab: (context) => FloatingActionButton(
        tooltip: t.takeAnIntake,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => ChooseSchedulePage(),
            ),
          );
        },
        child: const Icon(Symbols.add_rounded),
      ),
    ),
    MainTabConfig(
      title: t.nav_levels,
      page: const LevelsPage(),
      icon: Symbols.labs_rounded,
      navKey: const ValueKey('navTabLevels'),
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      buildActions: (context) => [
        IconButton(
          icon: const Icon(Symbols.lab_profile_rounded),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => BloodTestPage()),
            );
          },
        ),
      ],
      buildFab: (context) => FloatingActionButton(
        tooltip: t.addBloodTest,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (context) => NewBloodTestPage(),
            ),
          );
        },
        child: const Icon(Symbols.add_rounded),
      ),
    ),
    MainTabConfig(
      title: t.nav_supplies,
      page: const PharmacyPage(),
      icon: Symbols.medication_rounded,
      navKey: const ValueKey('navTabSupplies'),
      buildFab: (context) => FloatingActionButton(
        tooltip: t.addAnItem,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (context) => NestedNavigator(initialPage: NewItemPage()),
            ),
          );
        },
        child: const Icon(Symbols.add_rounded),
      ),
    ),
  ];
}
