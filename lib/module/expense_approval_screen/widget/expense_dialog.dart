import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/widget/app_text_style.dart';

import '../expense_controller.dart';

void showConfirmationDialog({
  required BuildContext context,
  required String actionTitle,
  required String message,
  required IconData icon,
  required Color color,
  required VoidCallback onConfirm,
  required ExpenseController expenseController,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: color.withValues(alpha: 0.1),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(height: 16),

              Text(
                actionTitle,
                style: AppTextStyle.common(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyle.common(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: color,
                        side: BorderSide(color: color),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Get.back(),
                      child: Text("Cancel", style: AppTextStyle.common(color: color)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Obx(() {
                    return Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          Get.back();
                          onConfirm();
                        },
                        child:
                            expenseController.isLoading.isTrue
                                ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    strokeWidth: 2.0,
                                  ),
                                )
                                : Text("Confirm", style: AppTextStyle.common(color: Colors.white)),
                      ),
                    );
                  }),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
