import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/order_model.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../controllers/admin_orders_controller.dart';

class AdminOrdersView extends GetView<AdminOrdersController> {
  const AdminOrdersView({super.key});

  static const _statusColors = {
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
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: Obx(() {
              final currentFilter = controller.filterStatus.value; // dibaca di sini supaya Obx ikut mengawasi
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.marginMobile, vertical: 8),
                itemCount: controller.statusOptions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final status = controller.statusOptions[index];
                  final selected = currentFilter == status;
                  return GestureDetector(
                    onTap: () => controller.filterStatus.value = status,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.primary : AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(AppRadius.full),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        status[0].toUpperCase() + status.substring(1),
                        style: AppTextStyles.labelMd.copyWith(
                          color: selected ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.loadOrders,
              child: Obx(() {
                if (controller.isLoading.value && controller.orders.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = controller.filteredOrders;
                if (list.isEmpty) {
                  return ListView(
                    children: const [
                      SizedBox(height: 120),
                      Center(child: Icon(Icons.receipt_long_outlined, size: 56, color: AppColors.outline)),
                      SizedBox(height: 12),
                      Center(child: Text('Tidak ada pesanan.')),
                    ],
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _OrderCard(order: list[index], controller: controller),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderModel order;
  final AdminOrdersController controller;

  const _OrderCard({required this.order, required this.controller});

  @override
  Widget build(BuildContext context) {
    final color = AdminOrdersView._statusColors[order.status] ?? AppColors.outline;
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
                child: Text(order.status, style: AppTextStyles.labelSm.copyWith(color: color, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(order.customerName ?? 'Pelanggan', style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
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
              Text('Total', style: AppTextStyles.bodyMd),
              Text(Formatters.rupiah(order.total), style: AppTextStyles.headlineSm.copyWith(fontSize: 14, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: DropdownButtonFormField<String>(
              value: order.status,
              decoration: const InputDecoration(
                labelText: 'Ubah status pesanan',
                isDense: true,
              ),
              items: const ['pending', 'diproses', 'dikirim', 'selesai', 'dibatalkan']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (value) {
                if (value != null && value != order.status) {
                  controller.updateStatus(order.id, value);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
