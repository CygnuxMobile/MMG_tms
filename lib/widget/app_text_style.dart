import 'package:flutter/material.dart';
import '../config/app_color.dart';

class AppTextStyle {
  static TextStyle common({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color color = Colors.black,
    FontStyle? fontStyle
  }) {
    return TextStyle(
      fontFamily: 'Figtree',
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      color: color,
    );
  }

  static TextStyle regular = TextStyle(
      fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.blackColor
  );
}
