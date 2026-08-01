import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/category_repository.dart';
import '../../../data/repositories/product_repository.dart';

class AdminProductsController extends GetxController {
  final ProductRepository _productRepo = ProductRepository();
  final CategoryRepository _categoryRepo = CategoryRepository();

  final products = <ProductModel>[].obs;
  final categories = <CategoryModel>[].obs;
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
        _productRepo.getAllForAdmin(),
        _categoryRepo.getAll(),
      ]);
      products.assignAll(results[0] as List<ProductModel>);
      categories.assignAll(results[1] as List<CategoryModel>);
    } catch (e) {
      Get.snackbar('Gagal memuat data', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleActive(ProductModel product) async {
    try {
      await _productRepo.toggleActive(product.id, !product.isActive);
      await loadData();
    } catch (e) {
      Get.snackbar('Gagal mengubah status', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }

  Future<void> deleteProduct(ProductModel product) async {
    try {
      await _productRepo.delete(product.id);
      products.removeWhere((p) => p.id == product.id);
      Get.snackbar('Berhasil', 'Menu "${product.name}" dihapus', snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Gagal menghapus', '$e', snackPosition: SnackPosition.BOTTOM);
    }
  }
}

/// Controller terpisah untuk form tambah/edit — supaya state form
/// (termasuk file gambar yang sedang dipilih) tidak bercampur dengan list.
class AdminProductFormController extends GetxController {
  final ProductRepository _productRepo = ProductRepository();
  final AdminProductsController _listController = Get.find<AdminProductsController>();

  ProductModel? editingProduct;

  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final prepTimeCtrl = TextEditingController(text: '20-30 mnt');

  final selectedCategoryId = Rxn<String>();
  final pickedImage = Rxn<File>();
  final existingImageUrl = ''.obs;
  final isActive = true.obs;
  final isSaving = false.obs;

  bool get isEditMode => editingProduct != null;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is ProductModel) {
      editingProduct = args;
      nameCtrl.text = args.name;
      descCtrl.text = args.description;
      priceCtrl.text = args.price.toStringAsFixed(0);
      prepTimeCtrl.text = args.prepTime;
      selectedCategoryId.value = args.categoryId;
      existingImageUrl.value = args.imageUrl;
      isActive.value = args.isActive;
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file != null) {
      pickedImage.value = File(file.path);
    }
  }

  Future<void> save() async {
    if (nameCtrl.text.trim().isEmpty || priceCtrl.text.trim().isEmpty) {
      Get.snackbar('Data belum lengkap', 'Nama dan harga wajib diisi', snackPosition: SnackPosition.BOTTOM);
      return;
    }
    final price = double.tryParse(priceCtrl.text.trim());
    if (price == null) {
      Get.snackbar('Harga tidak valid', 'Masukkan angka saja', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving.value = true;
    try {
      String imageUrl = existingImageUrl.value;
      if (pickedImage.value != null) {
        imageUrl = await _productRepo.uploadImage(pickedImage.value!);
      }

      final product = ProductModel(
        id: editingProduct?.id ?? '',
        categoryId: selectedCategoryId.value,
        name: nameCtrl.text.trim(),
        description: descCtrl.text.trim(),
        price: price,
        imageUrl: imageUrl,
        rating: editingProduct?.rating ?? 5.0,
        reviewCount: editingProduct?.reviewCount ?? 0,
        isActive: isActive.value,
        prepTime: prepTimeCtrl.text.trim(),
      );

      if (isEditMode) {
        await _productRepo.update(editingProduct!.id, product);
      } else {
        await _productRepo.create(product);
      }

      await _listController.loadData();
      Get.back();
      Get.snackbar(
        'Berhasil',
        isEditMode ? 'Menu berhasil diperbarui' : 'Menu baru berhasil ditambahkan',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Gagal menyimpan', '$e', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    descCtrl.dispose();
    priceCtrl.dispose();
    prepTimeCtrl.dispose();
    super.onClose();
  }
}
