import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

import '../../config/app_color.dart';
import '../../config/app_routes.dart';
import '../../config/app_shared_pref.dart';
import '../../config/app_url.dart';
import '../../model/app_version/get_app_version_model.dart';
import '../../utils/api_handler.dart';
import '../../utils/connection_handler.dart';
import '../../widget/app_tost.dart';

class SplashController extends GetxController {
  late VideoPlayerController controller;
  final player = AudioPlayer();
  RxList<Datum> appVersionData = <Datum>[].obs;

  StreamSubscription<bool>? _connectionSubscription;

  @override
  void onInit() {
    super.onInit();
    player.play(AssetSource('audio/welcome_tms_app.mp3'));

    // Start connection monitoring
    ConnectionService().initialize();

    _checkAndStart();
  }

  void _checkAndStart() {
    Future.delayed(Duration(milliseconds: 500), () {
      if (ConnectionService().hasConnection) {
        getVersionApi();
      } else {
        print("🛑 No internet, waiting for connection...");
        _connectionSubscription = ConnectionService().connectionChange.listen((isOnline) {
          if (isOnline) {
            print("✅ Internet connected, retrying version check");
            _connectionSubscription?.cancel();
            getVersionApi();
          }
        });
      }
    });
  }


  Future<void> getVersionApi() async {
    print("📲 Checking app version...");

    try {
      final response = await ApiHandler.getRequest(ApiEndPoint.getAppVersion);
      if (response.statusCode == 200 && response.data != null) {
        GetAppVersion getAppVersion = getAppVersionFromJson(response.data);
        appVersionData.value = getAppVersion.data;

        if (getAppVersion.data[0].codeDesc != ApiEndPoint.appVersion) {
          print("⚠️ Version mismatch");
          appUpdateDialog();
        } else {
          print("✅ Version OK, proceed to login");
          checkLogin();
        }
      } else {
        toastMessage(text: "Version check failed");
        checkLogin(); // fallback
      }
    } catch (e) {
      print("❌ Error during version API: $e");
      toastMessage(text: "No Internet / Server not reachable");
      checkLogin(); // fallback
    }
  }


  void checkLogin() {
    print("🔐 Checking login state...");
    Future.delayed(const Duration(seconds: 3, milliseconds: 500), () {
      if (Pref.getIsLogin() == false) {
        Get.offAllNamed(AppRoutes.login);
      } else {
        Get.offAllNamed(AppRoutes.dashBoard);
      }
    });
  }

  void appUpdateDialog() {
    print("🛠 Showing update dialog...");

    Get.defaultDialog(
      titlePadding: const EdgeInsets.only(top: 20),
      title: 'Update Available',
      radius: 10,
      backgroundColor: AppColors.whiteColor,
      barrierDismissible: false,
      content: Column(
        children: [
          const Icon(Icons.system_update, size: 60, color: Colors.orange),
          const SizedBox(height: 15),
          const Text(
            'A new version of the app is available.\nPlease update to continue.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const SizedBox(height: 25),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            icon: const Icon(Icons.open_in_new, color: Colors.white),
            label: const Text('Update Now', style: TextStyle(color: Colors.white)),
            onPressed: () {
              launchInBrowser();
            },
          ),
        ],
      ),
    );
  }


  Future<void> launchInBrowser() async {
    final Uri url = Uri.parse(Platform.isIOS ? "" : appVersionData[1].codeDesc);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  void onClose() {
    _connectionSubscription?.cancel();
    super.onClose();
  }
}
