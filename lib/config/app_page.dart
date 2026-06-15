import 'package:get/get.dart';
import 'package:mmg_driver/config/app_routes.dart';
import 'package:mmg_driver/module/dashboard_screen/dashboard_binding.dart';
import 'package:mmg_driver/module/dashboard_screen/dashboard_screen.dart';
import 'package:mmg_driver/module/expense_add/expense_add_bindings.dart';
import 'package:mmg_driver/module/expense_add/expense_add_screen.dart';
import 'package:mmg_driver/module/expense_approval_screen/expense_bindings.dart';
import 'package:mmg_driver/module/expense_approval_screen/expense_screen.dart';
import 'package:mmg_driver/module/login_screen/login_binding.dart';
import 'package:mmg_driver/module/login_screen/login_screen.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_binding.dart';
import 'package:mmg_driver/module/pod_upload/pod_upload_screen.dart';
import 'package:mmg_driver/module/pod_view/pod_view_binding.dart';
import 'package:mmg_driver/module/pod_view/pod_view_screen.dart';
import 'package:mmg_driver/module/splesh_screen/splash_binding.dart';
import 'package:mmg_driver/module/splesh_screen/splash_screen.dart';

List<GetPage> appPages = [
  GetPage(name: AppRoutes.splashScreen, page: () => SplashScreen(), binding: SplashBinding()),
  GetPage(name: AppRoutes.login, page: () => LoginScreen(), binding: LoginBinding()),
  GetPage(name: AppRoutes.dashBoard, page: () => DashboardScreen(), binding: DashboardBinding()),
  GetPage(name: AppRoutes.podUpload, page: () => PodUploadScreen(), binding: PodUploadBinding()),
  GetPage(name: AppRoutes.podView, page: () => PodViewScreen(), binding: PodViewBinding()),
  GetPage(name: AppRoutes.expenseApproval, page: () => ExpenseScreen(), binding: ExpenseBindings()),
  GetPage(
    name: AppRoutes.expenseAdd,
    page: () => ExpenseAddScreen(),
    binding: ExpenseAddBindings(),
  ),
];
