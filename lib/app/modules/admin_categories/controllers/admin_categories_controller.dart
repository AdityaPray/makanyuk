import 'package:get/get.dart';
import '../../../data/models/category_model.dart';
import '../../../data/repositories/category_repository.dart';

class AdminCategoriesController extends GetxController {
  final CategoryRepository _repo = CategoryRepository();

  final categories = <CategoryModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    isLoading.value = true;
    try {
      categories.assignAll(await _repo.getAll());
    } catch (e) {
      Get.snackbar('Gagal memuat kategori', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addCategory(String name) async {
    if (name.trim().isEmpty) return;
    try {
      await _repo.create(name.trim());
      await loadCategories();
      Get.back();
    } catch (e) {
      Get.snackbar('Gagal menambah', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> editCategory(String id, String name) async {
    if (name.trim().isEmpty) return;
    try {
      await _repo.update(id, name.trim());
      await loadCategories();
      Get.back();
    } catch (e) {
      Get.snackbar('Gagal mengubah', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      await _repo.delete(id);
      categories.removeWhere((c) => c.id == id);
    } catch (e) {
      Get.snackbar('Gagal menghapus', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }
}
