// SPDX-FileCopyrightText: 2026 Délia Cheminot <delia@cheminot.net>
//
// SPDX-License-Identifier: AGPL-3.0-only AND LicenseRef-Proxy AND LicenseRef-Digital-storefront-exception-1.2

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mona/i18n/translations.g.dart';
import 'package:mona/util/regex_patterns.dart';
import 'package:mona/util/string_parsing.dart';

class NumberInputDialog extends StatefulWidget {
  final String title;
  final String suffix;
  final Decimal? initialValue;
  final String? Function(String?) validator;
  final bool allowEmpty;

  const NumberInputDialog({
    super.key,
    required this.title,
    required this.suffix,
    required this.initialValue,
    required this.validator,
    this.allowEmpty = false,
  });

  @override
  State<NumberInputDialog> createState() => _NumberInputDialogState();
}

class _NumberInputDialogState extends State<NumberInputDialog> {
  late final _controller =
      TextEditingController(text: widget.initialValue?.toString() ?? '');

  String? get _error => widget.validator(_controller.text);

  Decimal? get _value {
    if (_error != null) return null;
    if (widget.allowEmpty && _controller.text.isEmpty) return Decimal.zero;
    return _controller.text.toDecimalOrNull;
  }

  void _submit() {
    final value = _value;
    if (value != null) Navigator.of(context).pop(value);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(RegexPatterns.floatNumber)),
        ],
        decoration: InputDecoration(
          suffixText: widget.suffix,
          errorText: _error,
        ),
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.cancel),
        ),
        TextButton(
          onPressed: _value == null ? null : _submit,
          child: Text(t.ok),
        ),
      ],
    );
  }
}
