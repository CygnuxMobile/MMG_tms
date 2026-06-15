import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mmg_driver/config/app_color.dart';
import 'package:mmg_driver/config/app_size.dart';
import 'package:mmg_driver/module/login_screen/login_controller.dart';
import 'package:mmg_driver/widget/app_button.dart';
import 'package:mmg_driver/widget/app_text_style.dart';

import '../../widget/app_textflied.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController loginController = Get.find<LoginController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/image/Computer login-rafiki.png", scale: 7),
                    Text(
                      "Welcome Back!",
                      style: AppTextStyle.common(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Please sign in to continue.",
                      style: AppTextStyle.common(
                        fontSize: 14,
                        color: AppColors.hintColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 40),
                    commonTextField(
                      isRequired: true,
                      needValidation: true,
                      controller: loginController.userIdController,
                      labelText: "Enter UserId",
                      headingText: "UserId",
                      validationMessage: "UserId",
                      textInputType: TextInputType.text,
                      horizontalPadding: EdgeInsets.symmetric(horizontal: 15),
                      onChange: (value) {},
                    ),
                    SizedBox(height: 20),
                    commonTextField(
                      isRequired: true,
                      needValidation: true,
                      controller: loginController.passwordController,
                      labelText: "Enter Password",
                      headingText: "Password",
                      validationMessage: "Password",
                      textInputType: TextInputType.text,
                      horizontalPadding: EdgeInsets.symmetric(horizontal: 15),
                      onChange: (value) {},
                    ),
                    SizedBox(height: 20),
                    Container(
                      width: AppSize.size(context).width * 0.50,
                      child: Obx(() {
                        return AppButton(
                          text: "Login",
                          isLoading: loginController.isLoading.value,
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              loginController.loginApi(
                                userID: loginController.userIdController.text.trim(),
                                password: loginController.passwordController.text.trim(),
                              );
                            }
                          },
                          color: AppColors.primaryColor,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
