import 'package:get/get.dart';
import '../../../data/models/user_profile_model.dart';
import '../../../data/repositories/profile_repository.dart';

class AccountController extends GetxController {
  final ProfileRepository _repo = ProfileRepository();

  final profile = Rxn<UserProfileModel>();
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    isLoading.value = true;
    try {
      profile.value = await _repo.getMyProfile();
    } catch (e) {
      Get.snackbar('Gagal memuat profil', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
