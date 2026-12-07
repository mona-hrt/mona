// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileContributor: Lesley Caramella "vani11agirl"
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:mona/data/model/date.dart';
import 'package:mona/data/model/intake_slot.dart';

IntakeSlot? findSlot(
  int scheduleId,
  DateTime scheduledTime,
  List<IntakeSlot> slots,
) {
  final targetSlots =
      slots.where((slot) => slot.schedule.id == scheduleId).toList();
  if (targetSlots.isEmpty) return null;

  var slot = targetSlots.firstWhereOrNull((slot) =>
      (slot.date == scheduledTime.toDate &&
          (slot.time == null ||
              slot.time == TimeOfDay.fromDateTime(scheduledTime))));

  slot ??= targetSlots.firstWhereOrNull(
      (slot) => (slot.time == TimeOfDay.fromDateTime(scheduledTime)));

  slot ??= targetSlots.length == 1 ? targetSlots.first : null;
  if (slot == null || slot.intake != null) return null;

  return slot;
}
