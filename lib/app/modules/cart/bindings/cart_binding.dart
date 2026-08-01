import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

/// CartController biasanya sudah dibuat permanent di InitialBinding,
/// binding ini hanya jaga-jaga jika CartView dibuka duluan.
class CartBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<CartController>()) {
      Get.put<CartController>(CartController(), permanent: true);
    }
  }
}
