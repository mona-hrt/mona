// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
// SPDX-FileCopyrightText: 2026 Alice Lorido "yakissa" <alice@lori.do>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mona/i18n/build_context_extensions.dart';
import 'package:mona/ui/constants/dimensions.dart';

class FormDateTimeField extends StatelessWidget {
  final DateTime datetime;
  final ValueChanged<DateTime> onChanged;
  final String label;
  final String? errorText;

  FormDateTimeField({
    required this.datetime,
    required this.onChanged,
    required this.label,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final String locale = context.intlLanguageTag;
    final DateFormat timeFormat = MediaQuery.of(context).alwaysUse24HourFormat
        ? DateFormat.Hm(locale)
        : DateFormat.jm(locale);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              controller: TextEditingController(
                  text: DateFormat.yMMMd(locale).format(datetime)),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                labelText: label,
                errorText: errorText,
                suffixIcon: errorText != null
                    ? Icon(Symbols.error_rounded)
                    : Icon(Symbols.calendar_today_rounded),
              ),
              readOnly: true,
              onTap: () => _selectDate(context),
            ),
          ),
          SizedBox(width: borderPadding),
          IntrinsicWidth(
            child: TextField(
              controller:
                  TextEditingController(text: timeFormat.format(datetime)),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                errorText: errorText,
                suffixIcon: errorText != null
                    ? Icon(Symbols.error_rounded)
                    : Icon(Symbols.access_time_rounded),
              ),
              readOnly: true,
              onTap: () => _selectTime(context),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: datetime,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      picked = DateTime(picked.year, picked.month, picked.day, datetime.hour,
          datetime.minute);
      onChanged(picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: datetime.hour, minute: datetime.minute));

    if (picked != null) {
      onChanged(DateTime(datetime.year, datetime.month, datetime.day,
          picked.hour, picked.minute));
    }
  }
}
