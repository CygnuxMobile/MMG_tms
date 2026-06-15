import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_shared_pref.dart';
import 'package:mmg_driver/config/app_url.dart';
import 'package:mmg_driver/model/expense_add/expense_add_List_model.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_controller.dart';

import '../../utils/api_handler.dart';

class ExpenseAddController extends GetxController {
  Rx<TextEditingController> formDate =
      TextEditingController(
        text: DateFormat('d MMM yyyy').format(DateTime.now().subtract(const Duration(days: 60))),
      ).obs;
  Rx<TextEditingController> toDate =
      TextEditingController(text: DateFormat('d MMM yyyy').format(DateTime.now()).toString()).obs;

  Rx<ApiStatus> advanceRequestListStatus = ApiStatus.none.obs;
  Rx<ApiStatus> expenseGetApiStatus = ApiStatus.none.obs;

  RxList<ExpenseRequestList> expenseRequestList = <ExpenseRequestList>[].obs;

  TextEditingController qtyController = TextEditingController();

  RxInt selectedTab = 0.obs;

  String slipNo = "";
  String slipDt = "";
  String vehicleNo = "";

  RxBool isSubmit = false.obs;

  advanceRequestListApi() async {
    advanceRequestListStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.advanceRequestList,
      data: {
        "userName": Pref.getUserId(),
        "companyCode": Pref.getCompanyCode(),
        "fromDate": formDate.value.text,
        "toDate": toDate.value.text,
        "brcd": Pref.getBranchCode(),
      },
    );

    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        ExpenseAddListResponse expenseAddListResponse = expenseAddListResponseFromJson(
          jsonEncode(response.data),
        );
        expenseRequestList.value = expenseAddListResponse.data.expenseRequestList;
        advanceRequestListStatus.value = ApiStatus.success;
      } else {
        advanceRequestListStatus.value = ApiStatus.error;
      }
    } else {
      advanceRequestListStatus.value = ApiStatus.error;
    }
  }

  expenseRequestGetApi() async {
    expenseGetApiStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.expenseRequestGet,
      data: {
        "userName": Pref.getUserId(),
        "companyCode": Pref.getCompanyCode(),
        "fromDate": formDate.value.text,
        "toDate": toDate.value.text,
        "brcd": Pref.getBranchCode(),
      },
    );
    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        expenseGetApiStatus.value = ApiStatus.success;
        slipNo = response.data["data"]["tripList"][0]["vSlipNo"];
        slipDt = response.data["data"]["tripList"][0]["vSlipDt"];
        vehicleNo = response.data["data"]["tripList"][0]["vehicleNo"];
      } else {
        expenseGetApiStatus.value = ApiStatus.error;
      }
    } else {
      expenseGetApiStatus.value = ApiStatus.error;
    }
  }

  expenseRequestSubmitApi({required Map<String, dynamic> data}) async {
    isSubmit.value = true;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.expenseRequestSubmit,
      data: data,
    );

    if (response.statusCode == 200) {
      if (response.data["status"] == 200) {
        qtyController.clear();
        Get.back();
        Get.snackbar(
          'Success',
          'Expense request submitted successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        isSubmit.value = false;
        advanceRequestListApi();
      } else {
        Get.snackbar(
          'Success',
          'Submission failed pleas try again!',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        isSubmit.value = false;
      }
    } else {
      Get.snackbar(
        'Success',
        'Submission failed pleas try again!',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isSubmit.value = false;
    }
  }
}
