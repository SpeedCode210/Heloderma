import 'package:flutter/material.dart';

import '../utils/locale_format.dart';

Widget helodermaDateField({
  required String title,
  required DateTime date,
  required VoidCallback onTap,
  required String locale,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: Colors.grey.shade300),
  );
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Text(
          title,
          textAlign: TextAlign.start,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
      ),
      TextFormField(
        key: ValueKey(date),
        initialValue: formatDate(date, locale),
        readOnly: true,
        onTap: onTap,
        decoration: InputDecoration(border: border, enabledBorder: border),
      ),
    ],
  );
}
