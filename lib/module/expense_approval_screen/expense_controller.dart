import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/model/expense_approval/advance_approval_model.dart';

import '../../config/app_shared_pref.dart';
import '../../config/app_url.dart';
import '../../model/expense_approval/fuel_list_model.dart';
import '../../utils/api_handler.dart';
import '../pod_upload/pod_upload_controller.dart';

class ExpenseController extends GetxController {
  Rx<TextEditingController> formDate =
      TextEditingController(
        text: DateFormat('d MMM yyyy').format(DateTime.now().subtract(const Duration(days: 60))),
      ).obs;
  Rx<TextEditingController> toDate =
      TextEditingController(text: DateFormat('d MMM yyyy').format(DateTime.now()).toString()).obs;

  Rx<ApiStatus> fuelApiStatus = ApiStatus.none.obs;
  Rx<ApiStatus> approveListApiStatus = ApiStatus.none.obs;

  RxList<Fuellist> fuelList = <Fuellist>[].obs;
  RxList<ApproveList> approveList = <ApproveList>[].obs;

  RxBool isLoading = false.obs;

  advanceApprovalListApi() async {
    approveListApiStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.advanceApprovalList,
      data: {
        "tripsheetNo": "",
        "fromDt": formDate.value.text,
        "toDt": toDate.value.text,
        "vehicleNo": "",
        "brcd": Pref.getBranchCode(),
        "companY_CODE": Pref.getCompanyCode(),
      },
    );
    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        AdvanceApprovalResponse advanceApprovalResponse = advanceApprovalResponseFromJson(
          jsonEncode(response.data),
        );
        approveList.value = advanceApprovalResponse.data.approveList;
        approveListApiStatus.value = ApiStatus.success;
      } else {
        approveListApiStatus.value = ApiStatus.error;
      }
    } else {
      approveListApiStatus.value = ApiStatus.error;
    }
  }

  advanceApprovalApi({required int index, required String type}) async {
    approveList[index].approveApiStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.advanceApproval,
      data: {
        "userName": Pref.getUserId(),
        "companyCode": Pref.getCompanyCode(),
        "brcd": Pref.getBranchCode(),
        "finYear": "${DateTime.now().year}",
        "yearVal": "",
        "type": type == "Approve" ? "A" : "R",
        "id": approveList[index].srno,
        "tripSheetNo": approveList[index].tripSheetNo,
      },
    );
    if (response.statusCode == 200) {
      if (response.data["status"] == 200) {
        approveList[index].approveApiStatus.value = ApiStatus.success;
        Get.snackbar(
          'Success',
          '${approveList[index].tripSheetNo} $type successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        approveList.removeAt(index);
      } else {
        approveList[index].approveApiStatus.value = ApiStatus.error;
      }
    } else {
      approveList[index].approveApiStatus.value = ApiStatus.error;
    }
    isLoading.value = false;
  }

  // fuelListApi() async {
  //   fuelApiStatus.value = ApiStatus.loading;
  //   final response = await ApiHandler.postRequest(
  //     url: ApiEndPoint.fuelList,
  //     data: {
  //       "tripSheetNo": "",
  //       "userName": Pref.getUserId(),
  //       "companyCode": Pref.getCompanyCode(),
  //       "fromDate": "31 Mar 2025",
  //       "toDate": "1 May 2025",
  //       "brcd": Pref.getBranchCode(),
  //     },
  //   );
  //
  //   if (response.statusCode == 200) {
  //     if (response.data["data"] != null) {
  //       fuelApiStatus.value = ApiStatus.success;
  //       FuelListResponse fuelListResponse = fuelListResponseFromJson(jsonEncode(response.data));
  //       fuelList.value = fuelListResponse.data.fuelList;
  //     } else {
  //       fuelApiStatus.value = ApiStatus.error;
  //     }
  //   } else {
  //     fuelApiStatus.value = ApiStatus.error;
  //   }
  // }
}
