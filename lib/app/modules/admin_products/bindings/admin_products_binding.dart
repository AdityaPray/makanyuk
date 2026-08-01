import 'package:get/get.dart';
import '../controllers/admin_products_controller.dart';

class AdminProductsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AdminProductsController>(AdminProductsController(), permanent: true);
  }
}

/// Binding khusus untuk halaman form tambah/edit menu.
class AdminProductFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminProductFormController>(() => AdminProductFormController());
  }
}
