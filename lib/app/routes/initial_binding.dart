import 'package:get/get.dart';
import '../modules/cart/controllers/cart_controller.dart';
import '../modules/auth/controllers/auth_controller.dart';

/// Binding global yang dijalankan sekali saat app pertama kali start.
/// CartController & AuthController didaftarkan permanent supaya:
/// - isi keranjang tetap ada selama app berjalan (tidak ter-dispose saat pindah halaman)
/// - AuthController (dipakai untuk logout) bisa diakses dari mana saja, termasuk Admin Panel
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CartController>(CartController(), permanent: true);
    Get.put<AuthController>(AuthController(), permanent: true);
  }
}
