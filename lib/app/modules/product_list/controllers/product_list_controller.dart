import 'package:get/get.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/category_repository.dart';
import '../../../data/repositories/product_repository.dart';

class ProductListController extends GetxController {
  final ProductRepository _productRepo = ProductRepository();
  final CategoryRepository _categoryRepo = CategoryRepository();

  final categories = <CategoryModel>[].obs;
  final selectedCategory = 'Semua'.obs;
  final sortBy = 'Populer'.obs;
  final allProducts = <ProductModel>[].obs;
  final searchQuery = ''.obs;
  final isLoading = false.obs;

  final sortOptions = const ['Populer', 'Termurah', 'Termahal', 'Rating'];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is String) {
      selectedCategory.value = args;
    }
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

  List<String> get categoryFilterLabels => ['Semua', ...categories.map((c) => c.name)];

  List<ProductModel> get filteredProducts {
    var list = allProducts.toList();
    if (selectedCategory.value != 'Semua') {
      list = list.where((p) => p.categoryName == selectedCategory.value).toList();
    }
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      list = list.where((p) => p.name.toLowerCase().contains(q)).toList();
    }
    switch (sortBy.value) {
      case 'Termurah':
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Termahal':
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Rating':
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      default:
        list.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }
    return list;
  }

  void selectCategory(String category) => selectedCategory.value = category;
  void selectSort(String sort) => sortBy.value = sort;

  void toggleFavorite(String productId) {
    final index = allProducts.indexWhere((p) => p.id == productId);
    if (index >= 0) {
      allProducts[index] =
          allProducts[index].copyWith(isFavorite: !allProducts[index].isFavorite);
    }
  }
}
