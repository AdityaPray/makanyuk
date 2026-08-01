import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/order_model.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../controllers/orders_controller.dart';

class OrdersView extends GetView<OrdersController> {
  const OrdersView({super.key});

  static const _statusLabel = {
    'pending': 'Menunggu Konfirmasi',
    'diproses': 'Sedang Diproses',
    'dikirim': 'Dalam Pengiriman',
    'selesai': 'Selesai',
    'dibatalkan': 'Dibatalkan',
  };

  static const _statusColor = {
    'pending': AppColors.outline,
    'diproses': AppColors.tertiary,
    'dikirim': AppColors.primaryContainer,
    'selesai': Color(0xFF2E7D32),
    'dibatalkan': AppColors.error,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Pesanan Saya', style: AppTextStyles.headlineSm)),
      body: RefreshIndicator(
        onRefresh: controller.loadOrders,
        child: Obx(() {
          if (controller.isLoading.value && controller.orders.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.orders.isEmpty) {
            return ListView(
              children: [
                const SizedBox(height: 100),
                Center(
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: const BoxDecoration(color: AppColors.surfaceContainerLow, shape: BoxShape.circle),
                    child: const Icon(Icons.receipt_long_outlined, size: 44, color: AppColors.outline),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Center(child: Text('Belum ada pesanan', style: AppTextStyles.headlineSm)),
                const SizedBox(height: 4),
                Center(
                  child: Text('Riwayat pesananmu akan muncul di sini.',
                      style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                ),
              ],
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            itemCount: controller.orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _OrderTile(order: controller.orders[index]),
          );
        }),
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  final OrderModel order;
  const _OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    final color = OrdersView._statusColor[order.status] ?? AppColors.outline;
    final label = OrdersView._statusLabel[order.status] ?? order.status;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('#${order.id.substring(0, 8)}', style: AppTextStyles.headlineSm.copyWith(fontSize: 14)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(AppRadius.full)),
                child: Text(label, style: AppTextStyles.labelSm.copyWith(color: color, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...order.items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text('${item.productName} x${item.quantity}',
                    style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
              )),
          const Divider(color: AppColors.surfaceVariant, height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Pembayaran', style: AppTextStyles.bodyMd),
              Text(Formatters.rupiah(order.total),
                  style: AppTextStyles.headlineSm.copyWith(fontSize: 14, color: AppColors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}
