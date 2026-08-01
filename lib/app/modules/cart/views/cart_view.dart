import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../../../data/models/cart_item_model.dart';
import '../controllers/cart_controller.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          if (controller.items.isEmpty) {
            return _EmptyCart();
          }
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Keranjang Belanja', style: AppTextStyles.headlineLgMobile.copyWith(fontSize: 24)),
                      const SizedBox(height: 4),
                      Text('Review pesanan Anda sebelum checkout.',
                          style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: AppSpacing.lg),

                      ...controller.items.map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.md),
                            child: _CartItemCard(item: item, controller: controller),
                          )),

                      const SizedBox(height: AppSpacing.sm),

                      // Ringkasan pesanan
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          border: Border.all(color: AppColors.surfaceVariant),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Ringkasan Pesanan', style: AppTextStyles.headlineSm),
                            const SizedBox(height: AppSpacing.md),
                            _SummaryRow(
                              label: 'Subtotal (${controller.totalItemCount} item)',
                              value: Formatters.rupiah(controller.subtotal),
                            ),
                            const SizedBox(height: 8),
                            _SummaryRow(
                              label: 'Biaya Pengiriman',
                              value: Formatters.rupiah(CartController.ongkosKirim),
                            ),
                            const SizedBox(height: 8),
                            _SummaryRow(
                              label: 'Biaya Layanan',
                              value: Formatters.rupiah(CartController.biayaLayanan),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                              child: Divider(color: AppColors.surfaceVariant),
                            ),
                            Text('Total Pembayaran',
                                style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                            Text(
                              Formatters.rupiah(controller.total),
                              style: AppTextStyles.headlineLgMobile.copyWith(fontSize: 22, color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Sticky checkout button
              Container(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  AppSpacing.md,
                  AppSpacing.marginMobile,
                  AppSpacing.md + MediaQuery.of(context).padding.bottom,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -4)),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () => Get.toNamed(Routes.checkout),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryContainer),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 8),
                      Text(Formatters.rupiah(controller.total),
                          style: AppTextStyles.headlineSm.copyWith(color: AppColors.onPrimary)),
                      Row(
                        children: const [
                          Text('Checkout'),
                          SizedBox(width: 6),
                          Icon(Icons.arrow_forward, size: 18, color: AppColors.onPrimary),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final CartController controller;

  const _CartItemCard({required this.item, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: CachedNetworkImage(
              imageUrl: item.product.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Container(width: 80, height: 80, color: AppColors.surfaceContainerLow),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(item.product.name,
                          maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyles.headlineSm.copyWith(fontSize: 14)),
                    ),
                    GestureDetector(
                      onTap: () => controller.removeItem(item.product.id),
                      child: const Icon(Icons.close, size: 18, color: AppColors.outline),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.note.isEmpty ? 'Original' : item.note,
                  style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(Formatters.rupiah(item.product.price),
                        style: AppTextStyles.headlineSm.copyWith(fontSize: 14, color: AppColors.secondary)),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            onPressed: () => controller.decrementItem(item.product.id),
                            icon: const Icon(Icons.remove, size: 16),
                          ),
                          SizedBox(
                            width: 20,
                            child: Text('${item.quantity}', textAlign: TextAlign.center, style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurface)),
                          ),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            onPressed: () => controller.incrementItem(item.product.id),
                            icon: const Icon(Icons.add, size: 16),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
        Text(value, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w600, color: AppColors.onSurface)),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(color: AppColors.surfaceContainerLow, shape: BoxShape.circle),
            child: const Icon(Icons.shopping_cart_outlined, size: 44, color: AppColors.outline),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('Keranjang masih kosong', style: AppTextStyles.headlineSm),
          const SizedBox(height: 4),
          Text('Yuk, mulai pesan makanan favoritmu.',
              style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
