import 'package:get/get.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_controller.dart';

class PodUploadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PodUploadController());
  }
}
