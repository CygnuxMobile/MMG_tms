import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_color.dart';
import 'package:mmg_driver/config/app_size.dart';
import 'package:mmg_driver/widget/app_button.dart';

import '../../../widget/app_text_style.dart';
import '../pod_upload_controller.dart';

podUploadBottomSheet(BuildContext context, PodUploadController podUploadController) {
  return showModalBottomSheet(
    context: context,
    builder: (builder) {
      return StatefulBuilder(
        builder: (_, setState) {
          return Container(
            color: Colors.transparent,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                Center(
                  child: Container(
                    height: 5,
                    width: 65,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text("Start Date", style: AppTextStyle.common(fontSize: 12)),
                ),
                const SizedBox(height: 3),
                Obx(() {
                  return GestureDetector(
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate:
                            podUploadController.formDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(podUploadController.formDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          podUploadController.formDate.value.text = DateFormat(
                            'd MMM yyyy',
                          ).format(picked);
                        });
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                      child: Container(
                        alignment: Alignment.centerLeft,
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                          child: Row(
                            children: [
                              Text(
                                podUploadController.formDate.value.text.isNotEmpty
                                    ? podUploadController.formDate.value.text
                                    : "Select Start Date",
                                style: AppTextStyle.common(fontSize: 16),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_month),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text("End Date", style: AppTextStyle.common(fontSize: 12)),
                ),
                const SizedBox(height: 3),
                Obx(() {
                  return GestureDetector(
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate:
                            podUploadController.toDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(podUploadController.toDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          podUploadController.toDate.value.text = DateFormat(
                            'd MMM yyyy',
                          ).format(picked);
                        });
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                      child: Container(
                        alignment: Alignment.centerLeft,
                        height: 50,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                          child: Row(
                            children: [
                              Text(
                                podUploadController.toDate.value.text.isNotEmpty
                                    ? podUploadController.toDate.value.text
                                    : "Select End Date",
                                style: AppTextStyle.regular.copyWith(fontSize: 16),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_month),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
                Center(
                  child: SizedBox(
                    height: AppSize.size(context).height * 0.06,
                    width: AppSize.size(context).width / 3,
                    child: AppButton(
                      color: AppColors.primaryColor,
                      onPressed: () {
                        podUploadController.podListApi();
                        Future.delayed(const Duration(milliseconds: 500), () {
                          Get.back();
                        });
                      },
                      text: "Apply Filter",
                      fontWeight: FontWeight.normal,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      );
    },
  );
}
