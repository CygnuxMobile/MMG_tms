import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_routes.dart';
import 'package:mmg_driver/config/app_shared_pref.dart';
import 'package:mmg_driver/config/app_url.dart';
import 'package:mmg_driver/module/dashboard_screen/widget/logout.dart';
import 'package:mmg_driver/widget/app_text_style.dart';

import '../../config/app_color.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text(
          "Dashboard",
          style: AppTextStyle.common(color: AppColors.blackColor, fontSize: 18),
        ),
        centerTitle: true,
        leading: Builder(
          builder:
              (context) => GestureDetector(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                child: Image.asset("assets/image/menu.png", scale: 24),
              ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xffeef4f5)),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min, // this line is key
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      child: ClipOval(
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Image.asset(
                            "assets/image/logo.png",
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "${Pref.getUserId()}",
                      style: AppTextStyle.common(
                        color: AppColors.blackColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.logout, color: AppColors.primaryColor),
              title: Text('Logout', style: AppTextStyle.common(fontSize: 16)),
              onTap: () {
                showLogoutDialog();
              },
            ),
            ListTile(
              title: Text("Version ${ApiEndPoint.appVersion}", style: AppTextStyle.common(fontSize: 16)),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  if (Pref.getEmpType() == "5")
                    buildMenuItem(
                      image: 'assets/image/podupload.png',
                      onTap: () {
                        Get.toNamed(AppRoutes.podUpload);
                      },
                    ),
                  if (Pref.getEmpType() == "5") SizedBox(height: 15),
                  if (Pref.getEmpType() == "5")
                    buildMenuItem(
                      image: 'assets/image/podview.png',
                      onTap: () {
                        Get.toNamed(AppRoutes.podView);
                      },
                    ),
                  if (Pref.getEmpType() == "5") SizedBox(height: 15),
                  if (Pref.getEmpType() == "5")
                    buildMenuItem(
                      image: 'assets/image/expance_add.png',
                      onTap: () {
                        Get.toNamed(AppRoutes.expenseAdd);
                      },
                    ),
                  if (Pref.getEmpType() == "5") SizedBox(height: 15),
                  if (Pref.getEmpType() != "5")
                    buildMenuItem(
                      image: 'assets/image/expense.png',
                      onTap: () {
                        Get.toNamed(AppRoutes.expenseApproval);
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildMenuItem({required VoidCallback onTap, required String image}) {
    return GestureDetector(onTap: onTap, child: SizedBox(child: Image.asset(image)));
  }
}
