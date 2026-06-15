import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_shared_pref.dart';

import '../../../config/app_color.dart';
import '../../../config/app_size.dart';
import '../../../widget/app_button.dart';
import '../../../widget/app_text_style.dart';
import '../../../widget/app_textflied.dart';
import '../../pod_upload/pod_upload_controller.dart';
import '../expense_add_controller.dart';

void showAddRequestBottomSheet({
  required BuildContext context,
  required ExpenseAddController expenseAddController,
}) {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
    isScrollControlled: true,
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          top: 16,
        ),
        child: Obx(() {
          if (expenseAddController.expenseGetApiStatus.value == ApiStatus.success) {
            return SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 60,
                        height: 5,
                        margin: EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    ),

                    Text(
                      'Add Expense Request',
                      style: AppTextStyle.common(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(height: 15),
                    _infoRow("Slip No", expenseAddController.slipNo),
                    _infoRow("Slip Date", expenseAddController.slipDt),
                    _infoRow("Vehicle No", expenseAddController.vehicleNo),

                    Divider(height: 32, thickness: 1, color: Colors.grey.shade300),
                    if (expenseAddController.selectedTab.value == 0)
                      commonTextField(
                        isRequired: true,
                        needValidation: true,
                        controller: expenseAddController.qtyController,
                        labelText: "Enter fuel in liters",
                        headingText: "Fuel (Liters)",
                        validationMessage: "Fuel",
                        textInputType: TextInputType.number,
                        horizontalPadding: EdgeInsets.symmetric(horizontal: 15),
                        onChange: (value) {},
                      )
                    else
                      commonTextField(
                        isRequired: true,
                        needValidation: true,
                        controller: expenseAddController.qtyController,
                        labelText: "Enter amount",
                        headingText: "Amount",
                        validationMessage: "Amount",
                        textInputType: TextInputType.number,
                        horizontalPadding: EdgeInsets.symmetric(horizontal: 15),
                        onChange: (value) {},
                      ),

                    SizedBox(height: 24),

                    Center(
                      child: SizedBox(
                        height: AppSize.size(context).height * 0.06,
                        width: AppSize.size(context).width / 2,
                        child: AppButton(
                          color: AppColors.primaryColor,
                          isLoading: expenseAddController.isSubmit.value,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              expenseAddController.expenseRequestSubmitApi(
                                data: {
                                  "tripsheetNo": expenseAddController.slipNo,
                                  "reqType":
                                      expenseAddController.selectedTab.value == 0 ? "Fuel" : "Adv",
                                  "qty":
                                      expenseAddController.selectedTab.value == 0
                                          ? int.parse(expenseAddController.qtyController.text)
                                          : 0,
                                  "advamt":
                                      expenseAddController.selectedTab.value == 1
                                          ? int.parse(expenseAddController.qtyController.text)
                                          : 0,
                                  "userName": Pref.getUserId(),
                                  "companyCode": Pref.getCompanyCode(),
                                  "brcd": Pref.getBranchCode(),
                                },
                              );
                            }
                          },
                          text: "Submit Request",
                          fontWeight: FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (expenseAddController.expenseGetApiStatus.value == ApiStatus.error) {
            return SizedBox(height: 100, child: Center(child: Text("No record found")));
          } else {
            return SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator(color: AppColors.primaryColor)),
            );
          }
        }),
      );
    },
  );
}

// Helper for consistent info rows
Widget _infoRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Text("$title: ", style: AppTextStyle.common(color: Color(0xff667085))),
        Expanded(child: Text(value, style: AppTextStyle.common(fontWeight: FontWeight.w600))),
      ],
    ),
  );
}
