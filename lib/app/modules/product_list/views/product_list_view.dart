import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../widgets/product_card.dart';
import '../../../widgets/category_chip.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/product_list_controller.dart';

class ProductListView extends GetView<ProductListController> {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.loadData,
          child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Pilihan Kategori', style: AppTextStyles.headlineLgMobile.copyWith(fontSize: 22)),
              const SizedBox(height: AppSpacing.md),
              TextField(
                onChanged: (v) => controller.searchQuery.value = v,
                decoration: InputDecoration(
                  hintText: 'Cari makanan yang kamu inginkan...',
                  prefixIcon: const Icon(Icons.search, color: AppColors.onSurfaceVariant),
                  filled: true,
                  fillColor: AppColors.surfaceContainerLowest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.surfaceVariant),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    borderSide: const BorderSide(color: AppColors.surfaceVariant),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Kategori filter
              Obx(() {
                if (controller.isLoading.value && controller.categories.isEmpty) {
                  return const SizedBox(height: 40, child: Center(child: CircularProgressIndicator(strokeWidth: 2)));
                }
                final labels = controller.categoryFilterLabels;
                final currentCategory = controller.selectedCategory.value; // dibaca di sini supaya Obx ikut mengawasi
                return SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: labels.length,
                    separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final cat = labels[index];
                      return CategoryChip(
                        label: cat,
                        selected: currentCategory == cat,
                        onTap: () => controller.selectCategory(cat),
                      );
                    },
                  ),
                );
              }),
              const SizedBox(height: AppSpacing.sm),

              // Sort filter
              Obx(() {
                final currentSort = controller.sortBy.value; // dibaca di sini supaya Obx bisa "mengawasi" perubahannya
                return SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.sortOptions.length,
                    separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final sort = controller.sortOptions[index];
                      final selected = currentSort == sort;
                      return GestureDetector(
                        onTap: () => controller.selectSort(sort),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                            border: Border.all(
                              color: selected ? AppColors.primary : AppColors.surfaceVariant,
                            ),
                          ),
                          child: Text(
                            sort,
                            style: AppTextStyles.labelMd.copyWith(
                              color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
              const SizedBox(height: AppSpacing.lg),

              Obx(() {
                if (controller.isLoading.value && controller.allProducts.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final products = controller.filteredProducts;
                if (products.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Text('Menu tidak ditemukan',
                          style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                    ),
                  );
                }
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: AppSpacing.md,
                    crossAxisSpacing: AppSpacing.md,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    final ProductModel product = products[index];
                    return ProductCard(
                      product: product,
                      onTap: () => Get.toNamed(Routes.productDetail, arguments: product),
                      onAdd: () => cart.addProduct(product),
                      onToggleFavorite: () => controller.toggleFavorite(product.id),
                    );
                  },
                );
              }),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
          ),
        ),
      ),
    );
  }
}
