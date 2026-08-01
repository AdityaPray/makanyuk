import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../controllers/admin_products_controller.dart';

class AdminProductsView extends GetView<AdminProductsController> {
  const AdminProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(Routes.adminProductForm),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Menu'),
        backgroundColor: AppColors.primary,
      ),
      body: RefreshIndicator(
        onRefresh: controller.loadData,
        child: Obx(() {
          if (controller.isLoading.value && controller.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.products.isEmpty) {
            return ListView(
              children: const [
                SizedBox(height: 120),
                Center(child: Icon(Icons.restaurant_menu, size: 56, color: AppColors.outline)),
                SizedBox(height: 12),
                Center(child: Text('Belum ada menu. Tekan "Tambah Menu" untuk mulai.')),
              ],
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: controller.products.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final product = controller.products[index];
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.surfaceVariant),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.def),
                      child: CachedNetworkImage(
                        imageUrl: product.imageUrl,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => Container(
                          width: 64,
                          height: 64,
                          color: AppColors.surfaceContainerLow,
                          child: const Icon(Icons.fastfood, color: AppColors.outline),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name, style: AppTextStyles.headlineSm.copyWith(fontSize: 14)),
                          const SizedBox(height: 2),
                          Text(
                            product.categoryName.isEmpty ? 'Tanpa kategori' : product.categoryName,
                            style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurfaceVariant),
                          ),
                          const SizedBox(height: 4),
                          Text(Formatters.rupiah(product.price),
                              style: AppTextStyles.bodyMd.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Switch(
                          value: product.isActive,
                          activeColor: AppColors.primary,
                          onChanged: (_) => controller.toggleActive(product),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Get.toNamed(Routes.adminProductForm, arguments: product),
                              icon: const Icon(Icons.edit_outlined, size: 20, color: AppColors.tertiary),
                            ),
                            IconButton(
                              onPressed: () => _confirmDelete(context, product.id, product.name),
                              icon: const Icon(Icons.delete_outline, size: 20, color: AppColors.error),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String id, String name) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus menu?'),
        content: Text('Menu "$name" akan dihapus permanen.'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              Get.back();
              final product = controller.products.firstWhere((p) => p.id == id);
              controller.deleteProduct(product);
            },
            child: const Text('Hapus', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
