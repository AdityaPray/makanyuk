import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../controllers/product_detail_controller.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final product = controller.product;

    return Scaffold(
      backgroundColor: AppColors.surfaceContainerLowest,
      body: Stack(
        children: [
          Column(
            children: [
              // Hero image
              Stack(
                children: [
                  SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: CachedNetworkImage(
                      imageUrl: product.imageUrl,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Container(color: AppColors.surfaceContainerLow),
                    ),
                  ),
                  Positioned(
                    top: 48,
                    left: AppSpacing.marginMobile,
                    right: AppSpacing.marginMobile,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _RoundIconButton(
                          icon: Icons.arrow_back,
                          onTap: () => Get.back(),
                        ),
                        Obx(
                          () => _RoundIconButton(
                            icon: controller.isFavorite.value
                                ? Icons.favorite
                                : Icons.favorite_border,
                            iconColor: AppColors.primaryContainer,
                            onTap: controller.toggleFavorite,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Content sheet
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                  ),
                  transform: Matrix4.translationValues(0, -24, 0),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.marginMobile,
                      AppSpacing.lg,
                      AppSpacing.marginMobile,
                      140,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(product.name, style: AppTextStyles.headlineLgMobile.copyWith(fontSize: 24)),
                            ),
                            Text(
                              Formatters.rupiah(product.price),
                              style: AppTextStyles.headlineMd.copyWith(color: AppColors.primaryContainer),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 18, color: AppColors.primaryContainer),
                            const SizedBox(width: 4),
                            Text('${product.rating}', style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                            const SizedBox(width: 4),
                            Text('(${(product.reviewCount / 1000).toStringAsFixed(1)}k ulasan)',
                                style: AppTextStyles.bodyMd.copyWith(color: AppColors.outline)),
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(color: AppColors.outline, shape: BoxShape.circle),
                            ),
                            Text(product.prepTime, style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          product.description,
                          style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant, height: 1.6),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(color: AppColors.surfaceVariant),
                        const SizedBox(height: AppSpacing.lg),
                        Text('Level Pedas', style: AppTextStyles.headlineSm),
                        const SizedBox(height: AppSpacing.md),
                        Obx(
                          () => Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: controller.spicyLevels.map((level) {
                              final selected = controller.spicyLevel.value == level;
                              return GestureDetector(
                                onTap: () => controller.selectSpicyLevel(level),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: selected ? AppColors.primaryContainer : AppColors.surfaceContainerLowest,
                                    borderRadius: BorderRadius.circular(AppRadius.full),
                                    border: Border.all(
                                      color: selected ? AppColors.primaryContainer : AppColors.surfaceVariant,
                                    ),
                                  ),
                                  child: Text(
                                    'Level $level',
                                    style: AppTextStyles.labelMd.copyWith(
                                      color: selected ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Sticky bottom bar: quantity + add to cart
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.md,
                AppSpacing.marginMobile,
                AppSpacing.md + MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 24,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Quantity stepper
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppRadius.full),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: controller.decrement,
                          icon: const Icon(Icons.remove, size: 18),
                          color: AppColors.onSurface,
                        ),
                        Obx(
                          () => SizedBox(
                            width: 20,
                            child: Text(
                              '${controller.quantity.value}',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.headlineSm,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: controller.increment,
                          icon: const Icon(Icons.add, size: 18, color: AppColors.onPrimary),
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.primaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: controller.addToCart,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryContainer,
                          // Tambahkan padding dalam tombol agar tidak terlalu mepet
                          padding: const EdgeInsets.symmetric(horizontal: 12), 
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Ganti Spacer dengan ini
                          children: [
                            // Bungkus teks kiri dengan Flexible & atur batas garisnya
                            const Flexible(
                              child: Text(
                                'Tambah', // Teks bisa dipersingkat agar muat
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8), // Jarak aman minimal
                            // Teks Harga
                            Text(
                              Formatters.rupiah(controller.totalPrice),
                              style: AppTextStyles.headlineSm.copyWith(color: AppColors.onPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onTap;

  const _RoundIconButton({required this.icon, required this.onTap, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest.withOpacity(0.85),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
          ],
        ),
        child: Icon(icon, color: iconColor ?? AppColors.onSurface, size: 20),
      ),
    );
  }
}
