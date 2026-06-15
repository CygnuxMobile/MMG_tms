import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/module/expense_add/expense_add_controller.dart';
import 'package:mmg_driver/module/expense_add/widget/expense_add_bottom_sheet.dart';
import 'package:mmg_driver/module/expense_add/widget/expense_add_filter.dart';

import '../../config/app_color.dart';
import '../../widget/app_text_style.dart';
import '../pod_upload/pod_upload_controller.dart';
import 'widget/expense_view_widget.dart';

class ExpenseAddScreen extends StatelessWidget {
  ExpenseAddScreen({super.key});

  final ExpenseAddController expenseAddController = Get.find<ExpenseAddController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      expenseAddController.advanceRequestListApi();
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Expense Add",
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Image.asset("assets/image/arrow-Left.png", scale: 22),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              expenseAddFilterBottomSheet(context, expenseAddController);
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/filter.png", scale: 22),
            ),
          ),
          GestureDetector(
            onTap: () {
              expenseAddController.expenseRequestGetApi();
              showAddRequestBottomSheet(
                context: context,
                expenseAddController: expenseAddController,
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset("assets/image/add.png", scale: 22),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          return Column(
            children: [
              const SizedBox(height: 12),
              _buildTabSwitcher(),
              const SizedBox(height: 10),
              Expanded(child: _buildExpenseList()),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTabSwitcher() {
    return Container(
      padding: const EdgeInsets.all(6),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border.all(color: const Color(0xffE2E4E9), width: 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(children: [_buildTab("Fuel", 0), _buildTab("Advance", 1)]),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = expenseAddController.selectedTab.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => expenseAddController.selectedTab.value = index,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyle.common(
              color: isSelected ? Colors.white : AppColors.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpenseList() {
    final status = expenseAddController.advanceRequestListStatus.value;

    if (status == ApiStatus.loading) {
      return Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
    } else if (status == ApiStatus.error) {
      return const Center(child: Text("No data found"));
    }

    final selectedType = expenseAddController.selectedTab.value == 0 ? "Fuel" : "Adv";

    final filteredList =
        expenseAddController.expenseRequestList
            .where((item) => item.requestType == selectedType)
            .toList()
            .reversed
            .toList();

    return filteredList.isEmpty
        ? const Center(child: Text("No requests available"))
        : ListView.builder(
          itemCount: filteredList.length,
          itemBuilder: (context, index) {
            final item = filteredList[index];
            return ExpenseViewWidget(
              tripSheetNo: item.tripSheetNo,
              vehicleNo: item.vehicleNo,
              requestDate: item.requestDate,
              amount: item.reqAmt.toString(),
              liter: item.reqLitre.toString(),
              requestType: item.requestType,
              status: item.reqFlag,
              approvedLiter: item.approvedLiter.toString(),
              approvedAmt: item.approvedAmt.toString(),
            );
          },
        );
  }
}
