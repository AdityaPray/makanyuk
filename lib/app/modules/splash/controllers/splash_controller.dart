import 'package:get/get.dart';
import '../../../data/supabase/supa_service.dart';
import '../../../routes/app_routes.dart';
import '../../auth/controllers/auth_controller.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(milliseconds: 1800));

    if (SupaService.isLoggedIn) {
      // Sesi login masih aktif -> langsung arahkan sesuai role, tanpa perlu login ulang.
      await Get.find<AuthController>().redirectByRole();
    } else {
      Get.offAllNamed(Routes.login);
    }
  }
}
