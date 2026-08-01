import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // PENTING: gunakan Get.put (eager), bukan lazyPut.
    // SplashView tidak membaca properti apapun dari controller di build(),
    // jadi kalau lazyPut, controller baru dibuat saat pertama kali diakses —
    // yang tidak pernah terjadi di sini — sehingga onReady() (yang berisi
    // timer navigasi ke halaman Login) tidak akan pernah dipanggil.
    Get.put<SplashController>(SplashController());
  }
}
