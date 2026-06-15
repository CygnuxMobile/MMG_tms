import 'package:get/get.dart';
import 'package:mmg_driver/module/expense_add/expense_add_controller.dart';

class ExpenseAddBindings extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ExpenseAddController());
  }
}
