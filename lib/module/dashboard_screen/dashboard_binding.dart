import 'package:get/get.dart';
import 'package:mmg_driver/module/dashboard_screen/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
  }
}
