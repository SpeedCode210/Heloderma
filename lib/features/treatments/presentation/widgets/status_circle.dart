import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

Widget statusCircle(String label, String status, {VoidCallback? onTap}) {
  Color bgColor = Colors.transparent;
  Color borderColor = Colors.grey[300]!;
  Color textColor = Colors.grey[400]!;

  if (status == 'taken') {
    bgColor = HelodermaColors.blue;
    borderColor = HelodermaColors.blue;
    textColor = Colors.white;
  } else if (status == 'missed') {
    bgColor = HelodermaColors.darkPink;
    borderColor = HelodermaColors.darkPink;
    textColor = Colors.white;
  }

  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(width: 1, color: borderColor),
      ),
      child: Text(label, style: TextStyle(color: textColor, fontSize: 12)),
    ),
  );
}
