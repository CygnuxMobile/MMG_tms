import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_color.dart';

import '../../../config/app_routes.dart';
import '../../../config/app_shared_pref.dart';
import '../../../widget/app_text_style.dart';

void showLogoutDialog() {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Logout', style: AppTextStyle.common(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text(
              'Are you sure you want to logout?',
              textAlign: TextAlign.center,
              style: AppTextStyle.common(fontSize: 16),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    side: BorderSide(color: AppColors.primaryColor),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Cancel',
                    style: AppTextStyle.common(fontSize: 16, color: AppColors.primaryColor),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Get.back();
                    Pref.clearAll();
                    Get.offAllNamed(AppRoutes.login);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    'Logout',
                    style: AppTextStyle.common(fontSize: 16, color: AppColors.whiteColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
