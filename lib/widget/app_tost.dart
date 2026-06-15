
import 'package:fluttertoast/fluttertoast.dart';

import '../config/app_color.dart';

toastMessage({required String text}) {
  if (text.toString().isNotEmpty) {
    Fluttertoast.showToast(
      msg: text,
      backgroundColor: AppColors.primaryColor,
      fontSize: 14,
      textColor: AppColors.whiteColor,
    );
  }
}