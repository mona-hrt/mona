// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Hexyliae
// SPDX-FileContributor: minipps
// SPDX-FileContributor: Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:io';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:m3e_core/m3e_core.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';
import 'package:mona/distribution.dart';
import 'package:mona/i18n/helpers/units_l10n.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/services/backup_service.dart';
import 'package:mona/services/notification_service.dart';
import 'package:mona/services/preferences_service.dart';
import 'package:mona/services/update_service.dart';
import 'package:mona/ui/constants/dimensions.dart';
import 'package:mona/ui/views/home/settings/application_sites_page.dart';
import 'package:mona/ui/views/home/settings/language_page.dart';
import 'package:mona/ui/views/home/settings/schedules/schedules_page.dart';
import 'package:mona/ui/views/home/settings/secret_settings_page.dart';
import 'package:mona/ui/views/home/settings/theme_page.dart';
import 'package:mona/ui/views/home/settings/time_on_hrt_page.dart';
import 'package:mona/ui/views/home/settings/units_page.dart';
import 'package:mona/ui/widgets/number_input_dialog.dart';
import 'package:mona/ui/widgets/switch_tile.dart';
import 'package:mona/ui/widgets/tappable_list_tile.dart';
import 'package:mona/util/validators.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

const _reportBugUrl = 'https://github.com/mona-hrt/mona/issues/new';
const _translateUrl = 'https://hosted.weblate.org/engage/mona/';
const _donateUrl = 'https://ko-fi.com/deliacheminot';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with WidgetsBindingObserver {
  late bool _notificationsEnabled;
  late bool _autoCheckUpdatesEnabled;
  bool _permissionGranted = true;
  bool _exactAlarmsGranted = true;
  late PreferencesService _preferencesService;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _preferencesService =
        Provider.of<PreferencesService>(context, listen: false);
    _notificationsEnabled = _preferencesService.notificationsEnabled;
    _autoCheckUpdatesEnabled = _preferencesService.autoCheckUpdatesEnabled;
    _checkPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermission();
    }
  }

  Future<void> _checkPermission() async {
    final granted = await NotificationService().hasPermission();
    final exactAlarmsGranted =
        await NotificationService().canScheduleExactAlarms();
    setState(() {
      _permissionGranted = granted;
      _exactAlarmsGranted = exactAlarmsGranted;
    });
  }

  Future<void> _toggleNotifications(bool value) async {
    if (value == true) {
      await NotificationService().requestNotificationPermission();
    }

    await _preferencesService.setNotificationsEnabled(value);
    await _checkPermission();

    setState(() {
      _notificationsEnabled = value;
    });
  }

  Future<void> _toggleAutoCheckUpdates(bool value) async {
    await _preferencesService.setAutoCheckUpdatesEnabled(value);

    setState(() {
      _autoCheckUpdatesEnabled = value;
    });
  }

  Future<void> _exportData() async {
    try {
      final box = context.findRenderObject() as RenderBox?;
      final origin =
          box != null ? box.localToGlobal(Offset.zero) & box.size : null;
      final success =
          await BackupService().exportData(sharePositionOrigin: origin);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.backupSaved),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.exportFailed(error: e))),
        );
      }
    }
  }

  Future<void> _importData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.importDataTitle),
        content: Text(t.importDataOverwriteWarning),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(t.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error),
            child: Text(t.importConfirm),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        final success = await BackupService().importData();
        if (success && mounted) {
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              title: Text(t.importSuccessfulTitle),
              content: Text(t.importRestartRequired),
              actions: [
                TextButton(
                  onPressed: () => exit(0),
                  child: Text(t.closeApp),
                ),
              ],
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(t.importFailed(error: e))),
          );
        }
      }
    }
  }

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: contentInset, vertical: 8.0),
      child: Text(title),
    );
  }

  @override
  Widget build(BuildContext context) {
    final medicationScheduleProvider =
        context.watch<MedicationScheduleProvider>();
    final preferencesService = context.watch<PreferencesService>();

    if (medicationScheduleProvider.isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(t.settingsTitle)),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t.settingsTitle)),
      body: ListView(
        padding: pagePadding +
            EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
        children: [
          _sectionHeader(t.schedulesAndNotifications),
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              TappableListTile(
                key: const ValueKey('settingsSchedulesTile'),
                title: t.schedules,
                subtitle: medicationScheduleProvider.schedules.isEmpty
                    ? t.noSchedules
                    : t.schedulesCreated(
                        count: medicationScheduleProvider.schedules.length),
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (context) => SchedulesPage(),
                  ));
                },
              ),
              SwitchTile(
                title: t.enableNotifications,
                subtitle: t.enableNotificationsDescription,
                value: _notificationsEnabled,
                onChanged: _toggleNotifications,
              ),
              if (_notificationsEnabled && !_permissionGranted)
                TappableListTile(
                  leading: const Icon(Symbols.info_rounded),
                  title: t.notificationsDisabledTitle,
                  subtitle: t.clickToOpenSettings,
                  trailing: const Icon(Symbols.chevron_right_rounded),
                  onTap: () async {
                    await openAppSettings();
                  },
                ),
              if (_notificationsEnabled &&
                  _permissionGranted &&
                  !_exactAlarmsGranted)
                TappableListTile(
                  leading: const Icon(Symbols.info_rounded),
                  title: t.exactRemindersDisabled,
                  subtitle: t.remindersDelayed,
                  trailing: const Icon(Symbols.chevron_right_rounded),
                  onTap: () async {
                    await openAppSettings();
                  },
                ),
            ],
          ),
          SizedBox(height: borderPadding),
          _sectionHeader(t.medicalSettings),
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              TappableListTile(
                key: const ValueKey('settingsInjectionSitesTile'),
                title: t.applicationSites,
                subtitle: t.applicationSitesDescription,
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (context) => const ApplicationSitesPage()));
                },
              ),
              TappableListTile(
                title: t.units,
                subtitle:
                    '${preferencesService.estradiolUnit.localizedName} & ${preferencesService.testosteroneUnit.localizedName}',
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (context) => UnitsPage()));
                },
              ),
              TappableListTile(
                title: t.bodyWeight,
                subtitle: preferencesService.bodyWeight == null
                    ? t.bodyWeightNotSet(weight: '70')
                    : '${Decimal.parse('${preferencesService.bodyWeight}')} ${t.unitKilogram}',
                trailing: preferencesService.bodyWeight == null
                    ? const Icon(Symbols.edit_rounded)
                    : IconButton(
                        icon: const Icon(Symbols.close_rounded),
                        tooltip: t.clear,
                        onPressed: () => preferencesService.setBodyWeight(null),
                      ),
                onTap: () async {
                  final value = await showDialog<Decimal>(
                    context: context,
                    builder: (_) => NumberInputDialog(
                      title: t.bodyWeight,
                      suffix: t.unitKilogram,
                      initialValue: preferencesService.bodyWeight == null
                          ? null
                          : Decimal.parse('${preferencesService.bodyWeight}'),
                      validator: validateBodyWeight,
                    ),
                  );
                  if (value != null) {
                    await preferencesService.setBodyWeight(value.toDouble());
                  }
                },
              ),
              TappableListTile(
                key: const ValueKey('settingsStartOfDayTile'),
                title: t.startOfDay,
                subtitle: t.startOfDayDescription(
                  time: preferencesService.logicalDayStart.format(context),
                ),
                trailing: const Icon(Symbols.access_time_rounded),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: preferencesService.logicalDayStart,
                  );
                  if (picked != null) {
                    await preferencesService.setLogicalDayStart(picked);
                  }
                },
              ),
              SwitchTile(
                title: t.LevelsCalibration,
                subtitle: t.LevelsCalibrationDescription,
                value: preferencesService.calibrationEnabled,
                onChanged: (value) =>
                    preferencesService.setCalibrationEnabled(value),
              ),
            ],
          ),
          SizedBox(height: borderPadding),
          _sectionHeader(t.general),
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              TappableListTile(
                title: t.language,
                subtitle: preferencesService.savedLanguageTag == null
                    ? t.languageFollowDevice
                    : (LanguagePage.nativeNameOf(
                            preferencesService.savedLanguageTag!) ??
                        preferencesService.savedLanguageTag!),
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                        builder: (context) => LanguagePage()),
                  );
                },
              ),
              TappableListTile(
                title: t.theme,
                subtitle: t.themeCustomizeColors,
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                        builder: (context) => const ThemePage()),
                  );
                },
              ),
              TappableListTile(
                title: t.HrtCounter,
                subtitle: t.HrtCounterDescription,
                trailing: const Icon(Symbols.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                        builder: (context) => const TimeOnHrtPage()),
                  );
                },
              ),
            ],
          ),
          if (isSelfUpdating) ...[
            SizedBox(height: borderPadding),
            _sectionHeader(t.updates),
            M3ESegmentedColumn(
              padding: EdgeInsets.zero,
              children: [
                SwitchTile(
                  title: t.autoUpdate,
                  subtitle: t.autoUpdateDescription,
                  value: _autoCheckUpdatesEnabled,
                  onChanged: _toggleAutoCheckUpdates,
                ),
                TappableListTile(
                  title: t.checkForUpdates,
                  subtitle: t.checkForUpdatesDescription,
                  trailing: const Icon(Symbols.update_rounded),
                  onTap: () => UpdateService().checkForUpdates(context),
                ),
              ],
            ),
          ],
          SizedBox(height: borderPadding),
          _sectionHeader(t.dataManagement),
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              TappableListTile(
                title: t.exportDataTitle,
                subtitle: t.exportDataSubtitle,
                trailing: const Icon(Symbols.upload_rounded),
                onTap: _exportData,
              ),
              TappableListTile(
                title: t.importDataTitle,
                subtitle: t.importDataSubtitle,
                trailing: const Icon(Symbols.download_rounded),
                onTap: _importData,
              ),
            ],
          ),
          SizedBox(height: borderPadding),
          _sectionHeader(t.getInvolved),
          M3ESegmentedColumn(
            padding: EdgeInsets.zero,
            children: [
              TappableListTile(
                title: t.reportBug,
                subtitle: t.reportBugDescription,
                trailing: const Icon(Symbols.bug_report_rounded),
                onTap: () => _openUrl(_reportBugUrl),
              ),
              TappableListTile(
                title: t.translateApp,
                subtitle: t.translateAppDescription,
                trailing: const Icon(Symbols.translate_rounded),
                onTap: () => _openUrl(_translateUrl),
              ),
              TappableListTile(
                title: t.donate,
                subtitle: t.donateDescription,
                trailing: const Icon(Symbols.favorite_rounded),
                onTap: () => _openUrl(_donateUrl),
              ),
            ],
          ),
          const SizedBox(height: 32),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();
              final info = snapshot.data!;
              return Center(
                child: GestureDetector(
                  onLongPress: () {
                    Navigator.of(context).push(MaterialPageRoute<void>(
                      builder: (context) => const SecretSettingsPage(),
                    ));
                  },
                  child: Text(
                    t.appVersion(version: info.version),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
