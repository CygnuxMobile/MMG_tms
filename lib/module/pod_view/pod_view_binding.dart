import 'package:get/get.dart';
import 'package:mmg_driver/module/pod_view/pod_view_controller.dart';

class PodViewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PodViewController());
  }
}
