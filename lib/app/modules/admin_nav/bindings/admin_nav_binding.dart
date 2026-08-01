import 'package:get/get.dart';
import '../controllers/admin_nav_controller.dart';
import '../../admin_products/controllers/admin_products_controller.dart';
import '../../admin_categories/controllers/admin_categories_controller.dart';
import '../../admin_orders/controllers/admin_orders_controller.dart';
import '../../admin_users/controllers/admin_users_controller.dart';

class AdminNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AdminNavController>(AdminNavController());
    Get.put<AdminProductsController>(AdminProductsController(), permanent: true);
    Get.lazyPut<AdminCategoriesController>(() => AdminCategoriesController());
    Get.lazyPut<AdminOrdersController>(() => AdminOrdersController());
    Get.lazyPut<AdminUsersController>(() => AdminUsersController());
  }
}
