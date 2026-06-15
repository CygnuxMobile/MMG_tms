import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/app_color.dart';
import '../config/app_textfiled_valideton.dart';
import 'app_text_style.dart';

Widget commonTextField({
  String? title,
  String? labelText,
  String? headingText,
  String? newPassValue2,
  String? startTime,
  EdgeInsetsGeometry? horizontalPadding,
  TextEditingController? controller,
  ScrollController? scrollController,
  String? validationMessage,
  bool needValidation = false,
  bool isEmailValidator = false,
  bool isPasswordValidator = false,
  bool isCardValidator = false,
  bool isCVCValidator = false,
  bool isExpiryYearValidator = false,
  bool isExpiryMonthValidator = false,
  bool isPhoneNumberValidator = false,
  bool isSamePasswordValidator = false,
  bool isRequired = false,
  bool obscureText = false,
  String? prefixImage,
  double? prefixImageScale,
  Widget? suffixIcon,
  Color? focusedBorderColor,
  Color? enabledBorder,
  int? maxLine,
  int? minLine,
  int? maxLength,
  bool readOnly = false,
  bool expands = false,
  TextInputType? textInputType,
  List<TextInputFormatter>? inputFormatters,
  Function(String v)? onChange,
  Function()? onTap,
  Color? bgColor,
  Color? textColor,
  // BorderRadius? radius,
  Color? hintColor,
  TextInputAction? action,
  FocusNode? focusNode,
  ContentInsertionConfiguration? configuration,
  bool? autoFocus,
  bool? enable,
  bool isShortTextField = false,
  bool isOnlyInputCharacter = false,
  bool isOnlyInputDigits = false,
  bool isNoLeadingZero = false,
  bool isMandatory = false,
  bool isOnlyDecimal = false,
  bool isNoSpaceAllow = false,
  bool isGetNo = false,
  bool isTimeValidator = false,
}) {
  return Column(
    children: [
      headingText != null
          ? Row(
            children: [
              Text(
                headingText ?? '',
                style: AppTextStyle.common(fontSize: 12, color: AppColors.blackColor),
              ),
              SizedBox(width: 2),
              isRequired ? Text('*', style: AppTextStyle.common(color: Colors.red)) : SizedBox(),
            ],
          )
          : SizedBox(),
      SizedBox(height: 3),
      TextFormField(
        cursorHeight: 18,
        scrollController: scrollController,
        focusNode: focusNode,
        autofocus: autoFocus ?? false,
        obscureText: obscureText,
        contentInsertionConfiguration: configuration,
        textInputAction: action,
        controller: controller,
        style: AppTextStyle.common(fontSize: 16, color: hintColor ?? AppColors.blackColor),
        maxLines: maxLine ?? 1,
        minLines: minLine ?? 1,
        maxLength: maxLength,
        onChanged: onChange,
        expands: expands,
        onTap: onTap,
        readOnly: readOnly,
        cursorColor: AppColors.blackColor,
        inputFormatters:
            inputFormatters ??
            [
              NoLeadingSpacesFormatter(),
              if (isPhoneNumberValidator) LengthLimitingTextInputFormatter(10),
              if (isOnlyInputCharacter) FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]+')),
              if (isOnlyInputDigits) FilteringTextInputFormatter.digitsOnly,
              if (isNoLeadingZero) NoLeadingZeroFormatter(),
              if (isOnlyDecimal) FilteringTextInputFormatter.allow(RegExp(r'^\d{0,3}(\.\d{0,2})?')),
              if (isNoSpaceAllow) FilteringTextInputFormatter.deny(RegExp(r'\s')),
              if (isGetNo) UpperCaseTextFormatter(),
              if (isEmailValidator) LowerCaseTextFormatter(),
            ],
        keyboardType: textInputType ?? TextInputType.text,
        decoration: InputDecoration(
          // labelText: labelText ?? "",
          counterText: "",
          hintText: labelText ?? "",
          hintStyle: AppTextStyle.common(fontSize: 14, color: AppColors.hintColor),
          labelStyle: AppTextStyle.common(fontSize: 14, color: AppColors.hintColor),
          filled: true,
          contentPadding: horizontalPadding,
          fillColor: bgColor ?? AppColors.transparentColor,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
          ),
          prefixIcon:
              prefixImage != null ? Image.asset(prefixImage, scale: prefixImageScale ?? 15) : null,
          suffixIcon: suffixIcon,
        ),
        validator:
            needValidation
                ? (v) {
                  return TextFieldValidation.validation(
                    message: validationMessage,
                    value: v!.trim(),
                  );
                }
                : null,
      ),
    ],
  );
}

class NoLeadingSpacesFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // Disallow leading spaces
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    } else if (newValue.text.startsWith('.')) {
      return oldValue;
    } else if (newValue.text.startsWith(',')) {
      return oldValue;
    }

    return newValue;
  }
}

class NoLeadingZeroFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text == '0') {
      // Prevents entering '0' as the first character
      return oldValue;
    } else if (newValue.text.startsWith('0')) {
      // Removes leading zeros
      return newValue.copyWith(
        text: newValue.text.replaceFirst(RegExp('^0+'), ''),
        selection: TextSelection.collapsed(offset: newValue.text.length),
      );
    } else {
      return newValue;
    }
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}

class LowerCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toLowerCase());
  }
}
