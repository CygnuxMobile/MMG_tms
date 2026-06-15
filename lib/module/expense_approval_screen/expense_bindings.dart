import 'package:get/get.dart';
import 'package:mmg_driver/module/expense_approval_screen/expense_controller.dart';

class ExpenseBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExpenseController());
  }
}
