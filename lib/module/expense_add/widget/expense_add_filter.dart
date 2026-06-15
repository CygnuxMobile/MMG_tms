import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mmg_driver/config/app_color.dart';
import 'package:mmg_driver/widget/app_button.dart';

import '../../../config/app_size.dart';
import '../../../widget/app_text_style.dart';
import '../expense_add_controller.dart';

expenseAddFilterBottomSheet(BuildContext context, ExpenseAddController expenseAddController) {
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
                            expenseAddController.formDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(expenseAddController.formDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          expenseAddController.formDate.value.text = DateFormat(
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
                                expenseAddController.formDate.value.text.isNotEmpty
                                    ? expenseAddController.formDate.value.text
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
                            expenseAddController.toDate.value.text.isNotEmpty
                                ? DateFormat(
                                  'd MMM yyyy',
                                ).parse(expenseAddController.toDate.value.text)
                                : DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          expenseAddController.toDate.value.text = DateFormat(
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
                                expenseAddController.toDate.value.text.isNotEmpty
                                    ? expenseAddController.toDate.value.text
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
                        expenseAddController.advanceRequestListApi();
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
