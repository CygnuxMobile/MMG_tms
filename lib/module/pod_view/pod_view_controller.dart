import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_url.dart';
import 'package:mmg_driver/model/pod_view/pod_view_api_List.dart';

import '../../config/app_shared_pref.dart';
import '../../utils/api_handler.dart';
import '../pod_upload/pod_upload_controller.dart';

class PodViewController extends GetxController {
  Rx<TextEditingController> formDate =
      TextEditingController(
        text: DateFormat('d MMM yyyy').format(DateTime.now().subtract(const Duration(days: 7))),
      ).obs;
  Rx<TextEditingController> toDate =
      TextEditingController(text: DateFormat('d MMM yyyy').format(DateTime.now()).toString()).obs;

  RxList<PodDetList> podDetList = <PodDetList>[].obs;

  Rx<ApiStatus> podViewListApiStatus = ApiStatus.none.obs;

  podViewApi() async {
    podViewListApiStatus.value = ApiStatus.loading;
    final response = await ApiHandler.postRequest(
      url: ApiEndPoint.podViewList,
      data: {
        "brcd": "HQTR",
        "userName": Pref.getUserId(),
        "companyCode": Pref.getCompanyCode(),
        "fromDate": formDate.value.text,
        "toDate": toDate.value.text,
        "gcNo": "",
      },
    );

    if (response.statusCode == 200) {
      if (response.data["data"] != null) {
        PodViewListResponse podViewListResponse = podViewListResponseFromJson(
          jsonEncode(response.data),
        );
        podDetList.value = podViewListResponse.data.podDetList;
        podViewListApiStatus.value = ApiStatus.success;
      } else {
        podViewListApiStatus.value = ApiStatus.error;
      }
    } else {
      podViewListApiStatus.value = ApiStatus.error;
    }
  }
}
