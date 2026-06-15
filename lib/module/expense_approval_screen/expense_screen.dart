import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/module/expense_approval_screen/expense_controller.dart';
import 'package:mmg_driver/module/expense_approval_screen/widget/expense_dialog.dart';
import 'package:mmg_driver/module/expense_approval_screen/widget/expense_filter.dart';

import '../../config/app_color.dart';
import '../../widget/app_text_style.dart';
import '../pod_upload/pod_upload_controller.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  int selectedTab = 0;

  ExpenseController expenseController = Get.find<ExpenseController>();

  @override
  void initState() {
    // TODO: implement initState
    // expenseController.fuelListApi();
    expenseController.advanceApprovalListApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),
      appBar: AppBar(
        title: Text(
          "Expense Approval",
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },

          child: Image.asset("assets/image/arrow-Left.png", scale: 22),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              expenseBottomSheet(context, expenseController);
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/filter.png", scale: 22),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (expenseController.approveListApiStatus.value == ApiStatus.success) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: ListView.builder(
                itemCount: expenseController.approveList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Color(0xffE2E4E9), width: 1),
                        color: Color(0xffFFFFFF),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "TripSheet No : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  expenseController.approveList[index].tripSheetNo,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Vehicle No : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  expenseController.approveList[index].vehicleNo,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Driver : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  expenseController.approveList[index].driver,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Transaction type : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  expenseController.approveList[index].advTranstype,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Amount : ",
                                  style: AppTextStyle.common(color: Color(0xff667085)),
                                ),
                                Text(
                                  expenseController.approveList[index].advAmt,
                                  style: AppTextStyle.common(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {
                                      showConfirmationDialog(
                                        context: context,
                                        expenseController: expenseController,
                                        actionTitle: "Reject",
                                        message: "Are you sure you want to reject this expense?",
                                        icon: Icons.cancel_rounded,
                                        color: Color(0xffCD2718),
                                        onConfirm: () {
                                          expenseController.isLoading.value = true;
                                          expenseController.advanceApprovalApi(
                                            index: index,
                                            type: "Reject",
                                          );
                                        },
                                      );
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: Colors.red.shade50,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Icon(Icons.close, color: Color(0xffCD2718)),
                                        SizedBox(width: 6),
                                        Text("Reject", style: TextStyle(color: Color(0xffCD2718))),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {
                                      showConfirmationDialog(
                                        context: context,
                                        expenseController: expenseController,
                                        actionTitle: "Approve",
                                        message: "Are you sure you want to approve this expense?",
                                        icon: Icons.check_circle_rounded,
                                        color: Colors.green,
                                        onConfirm: () {
                                          expenseController.isLoading.value = true;
                                          expenseController.advanceApprovalApi(
                                            index: index,
                                            type: "Approve",
                                          );
                                        },
                                      );
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: Colors.green.shade50,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    child:
                                        expenseController.isLoading.isTrue &&
                                                expenseController
                                                        .approveList[index]
                                                        .approveApiStatus
                                                        .value ==
                                                    ApiStatus.loading
                                            ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.0,
                                                valueColor: AlwaysStoppedAnimation<Color>(
                                                  Colors.green,
                                                ),
                                              ),
                                            )
                                            : Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: const [
                                                Icon(Icons.check, color: Colors.green),
                                                SizedBox(width: 6),
                                                Text(
                                                  "Approve",
                                                  style: TextStyle(color: Colors.green),
                                                ),
                                              ],
                                            ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          } else if (expenseController.approveListApiStatus.value == ApiStatus.error) {
            return Center(child: Text("No data found"));
          } else {
            return Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
          }
        }),
        // child: Column(
        //   children: [
        //     const SizedBox(height: 16),
        //     Container(
        //       padding: const EdgeInsets.all(6),
        //       margin: const EdgeInsets.symmetric(horizontal: 15),
        //       decoration: BoxDecoration(
        //         color: Color(0xffdde7ff),
        //         borderRadius: BorderRadius.circular(10),
        //       ),
        //       child: Row(
        //         children: [
        //           Expanded(
        //             child: GestureDetector(
        //               onTap: () => setState(() => selectedTab = 0),
        //               child: Container(
        //                 padding: const EdgeInsets.symmetric(vertical: 10),
        //                 decoration: BoxDecoration(
        //                   color: selectedTab == 0 ? AppColors.primaryColor : Colors.transparent,
        //                   borderRadius: BorderRadius.circular(10),
        //                 ),
        //                 alignment: Alignment.center,
        //                 child: Row(
        //                   mainAxisAlignment: MainAxisAlignment.center,
        //                   children: [
        //                     Text(
        //                       "FuelApproval",
        //                       style: TextStyle(
        //                         color: selectedTab == 0 ? Colors.white : AppColors.primaryColor,
        //                         fontWeight: FontWeight.bold,
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ),
        //           ),
        //           Expanded(
        //             child: GestureDetector(
        //               onTap: () => setState(() => selectedTab = 1),
        //               child: Container(
        //                 padding: const EdgeInsets.symmetric(vertical: 10),
        //                 decoration: BoxDecoration(
        //                   color: selectedTab == 1 ? AppColors.primaryColor : Colors.transparent,
        //                   borderRadius: BorderRadius.circular(10),
        //                 ),
        //                 alignment: Alignment.center,
        //                 child: Row(
        //                   mainAxisAlignment: MainAxisAlignment.center,
        //                   children: [
        //                     Text(
        //                       "AdvanceApproval",
        //                       style: TextStyle(
        //                         color: selectedTab == 1 ? Colors.white : AppColors.primaryColor,
        //                         fontWeight: FontWeight.bold,
        //                       ),
        //                     ),
        //                   ],
        //                 ),
        //               ),
        //             ),
        //           ),
        //         ],
        //       ),
        //     ),
        //     if (selectedTab == 0)
        //       Expanded(
        //         child: Obx(() {
        //           if (expenseController.fuelApiStatus.value == ApiStatus.success) {
        //             return Padding(
        //               padding: const EdgeInsets.all(8.0),
        //               child: ListView.builder(
        //                 itemCount: expenseController.fuelList.length,
        //                 itemBuilder: (context, index) {
        //                   return Padding(
        //                     padding: const EdgeInsets.all(8.0),
        //                     child: Container(
        //                       decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.circular(10),
        //                         border: Border.all(color: AppColors.primaryColor, width: 1),
        //                         color: Color(0xffdde7ff),
        //                       ),
        //                       child: Padding(
        //                         padding: const EdgeInsets.all(8.0),
        //                         child: Column(
        //                           children: [
        //                             Row(
        //                               children: [
        //                                 Text("Slip No : ", style: AppTextStyle.common()),
        //                                 Text(
        //                                   expenseController.fuelList[index].vSlipNo,
        //                                   style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                 ),
        //                               ],
        //                             ),
        //                             Row(
        //                               children: [
        //                                 Text("Liter : ", style: AppTextStyle.common()),
        //                                 Text(
        //                                   expenseController.fuelList[index].quantityinliter
        //                                       .toString(),
        //                                   style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                 ),
        //                                 Spacer(),
        //                                 Text("Rate : ", style: AppTextStyle.common()),
        //                                 Text(
        //                                   expenseController.fuelList[index].rate.toString(),
        //                                   style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                 ),
        //                               ],
        //                             ),
        //                             Row(
        //                               children: [
        //                                 Text("Amount : ", style: AppTextStyle.common()),
        //                                 Text(
        //                                   expenseController.fuelList[index].amount.toString(),
        //                                   style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                 ),
        //                               ],
        //                             ),
        //                             Row(
        //                               children: [
        //                                 Text("Vehicle No : ", style: AppTextStyle.common()),
        //                                 Text(
        //                                   expenseController.fuelList[index].vehicleNo,
        //                                   style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                 ),
        //                               ],
        //                             ),
        //                             Row(
        //                               crossAxisAlignment: CrossAxisAlignment.start,
        //                               children: [
        //                                 Text("Driver Name : ", style: AppTextStyle.common()),
        //                                 Expanded(
        //                                   child: Text(
        //                                     expenseController.fuelList[index].driverName,
        //                                     style: AppTextStyle.common(fontWeight: FontWeight.bold),
        //                                   ),
        //                                 ),
        //                               ],
        //                             ),
        //                           ],
        //                         ),
        //                       ),
        //                     ),
        //                   );
        //                 },
        //               ),
        //             );
        //           } else {
        //             return Center(child: CircularProgressIndicator());
        //           }
        //         }),
        //       )
        //     else
        //       const Center(child: Text("AdvanceApproval Content")),
        //   ],
        // ),
      ),
    );
  }
}
