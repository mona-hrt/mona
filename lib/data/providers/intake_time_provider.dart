// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:mona/data/model/scheduling_strategy.dart';
import 'package:mona/data/providers/medication_schedule_provider.dart';

class IntakeTimeProvider extends ChangeNotifier with WidgetsBindingObserver {
  final MedicationScheduleProvider _scheduleProvider;
  Timer? _timer;
  DateTime? _next;

  IntakeTimeProvider(this._scheduleProvider) {
    WidgetsBinding.instance.addObserver(this);
    _scheduleProvider.addListener(_plan);
    _plan();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final next = _next;
      if (next != null && !clock.now().isBefore(next)) {
        notifyListeners();
      }
      _plan();
    } else if (state == AppLifecycleState.paused) {
      _timer?.cancel();
    }
  }

  void _plan() {
    _timer?.cancel();
    final now = clock.now();

    _next = _scheduleProvider.schedules
        .map((schedule) => schedule.scheduling)
        .whereType<DailySchedule>()
        .expand((scheduling) => scheduling.intakeTimes)
        .map((time) => _nextWallClockTime(now, time))
        .minOrNull;
    final next = _next;
    if (next == null) return;

    final delay = next.difference(now) +
        const Duration(seconds: 1); // 1 second of slack to avoid race condition
    _timer = Timer(delay, () {
      notifyListeners();
      _plan();
    });
  }

  DateTime _nextWallClockTime(DateTime now, TimeOfDay time) {
    final today =
        DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return today.isAfter(now)
        ? today
        : DateTime(now.year, now.month, now.day + 1, time.hour, time.minute);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scheduleProvider.removeListener(_plan);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
