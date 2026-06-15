import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_color.dart';
import 'package:mmg_driver/widget/app_button.dart';

import '../../../config/app_size.dart';
import '../../../widget/app_text_style.dart';
import '../expense_controller.dart';

expenseBottomSheet(BuildContext context, ExpenseController expenseController) {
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
                            expenseController.formDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(expenseController.formDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          expenseController.formDate.value.text = DateFormat(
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
                                expenseController.formDate.value.text.isNotEmpty
                                    ? expenseController.formDate.value.text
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
                            expenseController.toDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(expenseController.toDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          expenseController.toDate.value.text = DateFormat(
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
                                expenseController.toDate.value.text.isNotEmpty
                                    ? expenseController.toDate.value.text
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
                        expenseController.advanceApprovalListApi();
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
