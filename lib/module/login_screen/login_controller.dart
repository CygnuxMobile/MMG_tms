import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_routes.dart';
import 'package:mmg_driver/config/app_url.dart';
import 'package:mmg_driver/model/login/login_model.dart';

import '../../config/app_shared_pref.dart';
import '../../main.dart';
import '../../utils/api_handler.dart';
import '../../widget/app_tost.dart';

class LoginController extends GetxController {
  final TextEditingController userIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxBool isLoading = false.obs;

  loginApi({required String userID, required String password}) async {
    isLoading.value = true;

    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.login,
      data: {"username": userID, "password": password},
    );

    isLoading.value = false;
    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        LoginApiResponse loginApiResponse = loginApiResponseFromJson(jsonEncode(response.data));
        pref!.setString(LocalStorageKey.token, loginApiResponse.data.token);
        pref!.setString(LocalStorageKey.userId, loginApiResponse.data.userId);
        pref!.setString(LocalStorageKey.branchCode, loginApiResponse.data.branchCode);
        pref!.setString(LocalStorageKey.companyCode, loginApiResponse.data.baseCompanyCode);
        pref!.setBool(LocalStorageKey.isLogin, true);
        pref!.setString(LocalStorageKey.empType, loginApiResponse.data.empType);
        Get.toNamed(AppRoutes.dashBoard);
      } else {
        toastMessage(text: "Please Enter Valid Username Password");
      }
    } else {
      toastMessage(text: "Please Enter Valid Username Password");
    }
  }
}
