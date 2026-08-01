import 'package:get/get.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/category_repository.dart';
import '../../../data/repositories/product_repository.dart';

class HomeController extends GetxController {
  final ProductRepository _productRepo = ProductRepository();
  final CategoryRepository _categoryRepo = CategoryRepository();

  final categories = <CategoryModel>[].obs;
  final allProducts = <ProductModel>[].obs;
  final selectedCategory = 'Semua'.obs;
  final searchQuery = ''.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _productRepo.getActiveProducts(),
        _categoryRepo.getAll(),
      ]);
      allProducts.assignAll(results[0] as List<ProductModel>);
      categories.assignAll(results[1] as List<CategoryModel>);
    } catch (e) {
      Get.snackbar('Gagal memuat menu', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  List<ProductModel> get filteredProducts {
    var list = allProducts.toList();
    if (selectedCategory.value != 'Semua') {
      list = list.where((p) => p.categoryName == selectedCategory.value).toList();
    }
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      list = list.where((p) => p.name.toLowerCase().contains(q)).toList();
    }
    return list;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void toggleFavorite(String productId) {
    final index = allProducts.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      allProducts[index] =
          allProducts[index].copyWith(isFavorite: !allProducts[index].isFavorite);
    }
  }
}
