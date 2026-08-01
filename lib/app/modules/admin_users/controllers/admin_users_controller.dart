import 'package:get/get.dart';
import '../../../data/models/user_profile_model.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/supabase/supa_service.dart';

class AdminUsersController extends GetxController {
  final ProfileRepository _repo = ProfileRepository();

  final users = <UserProfileModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }

  Future<void> loadUsers() async {
    isLoading.value = true;
    try {
      users.assignAll(await _repo.getAllUsers());
    } catch (e) {
      Get.snackbar('Gagal memuat pengguna', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleRole(UserProfileModel user) async {
    // Cegah admin menurunkan role dirinya sendiri secara tidak sengaja
    // dari daftar (supaya tidak terkunci keluar dari Admin Panel).
    if (user.id == SupaService.currentUser?.id) {
      Get.snackbar('Tidak bisa diubah', 'Kamu tidak bisa mengubah role akunmu sendiri di sini.',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }
    final newRole = user.isAdmin ? 'customer' : 'admin';
    try {
      await _repo.updateRole(user.id, newRole);
      await loadUsers();
    } catch (e) {
      Get.snackbar('Gagal mengubah role', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
