import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/supabase/supa_service.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final obscurePassword = true.obs;
  final isLoading = false.obs;

  final ProfileRepository _profileRepo = ProfileRepository();

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void _showError(String message) {
    Get.snackbar(
      'Gagal masuk',
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  Future<void> login() async {
    final email = emailCtrl.text.trim();
    final password = passwordCtrl.text.trim();
    if (email.isEmpty || password.isEmpty) {
      _showError('Email dan kata sandi wajib diisi');
      return;
    }

    isLoading.value = true;
    try {
      await SupaService.client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      await redirectByRole();
    } on AuthException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('Terjadi kesalahan. Coba lagi.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Dipanggil dari halaman Daftar (RegisterView).
  Future<void> register(String fullName, String email, String password) async {
    if (fullName.trim().isEmpty || email.trim().isEmpty || password.trim().isEmpty) {
      _showError('Semua kolom wajib diisi');
      return;
    }
    if (password.length < 6) {
      _showError('Kata sandi minimal 6 karakter');
      return;
    }

    isLoading.value = true;
    try {
      await SupaService.client.auth.signUp(
        email: email.trim(),
        password: password.trim(),
        data: {'full_name': fullName.trim()},
      );
      Get.snackbar(
        'Pendaftaran berhasil',
        'Silakan masuk dengan akun barumu.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      Get.offAllNamed(Routes.login);
    } on AuthException catch (e) {
      _showError(e.message);
    } catch (e) {
      _showError('Terjadi kesalahan. Coba lagi.');
    } finally {
      isLoading.value = false;
    }
  }

  /// Cek role user yang baru login/session aktif, lalu arahkan ke
  /// panel Admin atau ke aplikasi Customer. Dipakai juga oleh SplashController
  /// saat mengecek sesi yang masih aktif.
  Future<void> redirectByRole() async {
    try {
      final profile = await _profileRepo.getMyProfile();
      if (profile.isAdmin) {
        Get.offAllNamed(Routes.adminNav);
      } else {
        Get.offAllNamed(Routes.nav);
      }
    } catch (_) {
      // Profil belum terbentuk (race condition trigger) -> anggap customer.
      Get.offAllNamed(Routes.nav);
    }
  }

  Future<void> logout() async {
    await SupaService.client.auth.signOut();
    Get.offAllNamed(Routes.login);
  }

  @override
  void onClose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.onClose();
  }
}
