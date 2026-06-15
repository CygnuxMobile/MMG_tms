import 'package:flutter/material.dart';
import 'package:mmg_driver/widget/app_text_style.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double borderRadius;
  final double fontSize;
  final double buttonHeight;
  final double buttonWidth;
  final FontWeight fontWeight;
  final IconData? icon;
  final Color? iconColor;
  final TextStyle? textStyle;
  final double padding;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.blue,
    this.textColor = Colors.white,
    this.borderRadius = 16.0,
    this.fontSize = 16.0,
    this.fontWeight = FontWeight.w600,
    this.icon,
    this.iconColor,
    this.padding = 12.0,
    this.buttonWidth = 12.0,
    this.buttonHeight = 12.0,
    this.textStyle,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(buttonWidth, buttonHeight),
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: padding, horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
      ),
      onPressed: () {
        if (!isLoading) {
          onPressed();
        }
      },
      child:
          isLoading
              ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  strokeWidth: 2.0,
                ),
              )
              : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: iconColor ?? textColor),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style:
                        textStyle ??
                        AppTextStyle.common(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: textColor,
                        ),
                  ),
                ],
              ),
    );
  }
}
