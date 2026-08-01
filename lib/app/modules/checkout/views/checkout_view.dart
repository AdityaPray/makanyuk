import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../utils/formatters.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/checkout_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  void _showEditAddressDialog(BuildContext context) {
    final addressCtrl = TextEditingController(
      text: controller.address.value.startsWith('Alamat belum diatur')
          ? ''
          : controller.address.value,
    );
    final phoneCtrl = TextEditingController(text: controller.phone.value);

    Get.dialog(
      AlertDialog(
        title: const Text('Ubah Alamat Pengiriman'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: addressCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Alamat lengkap'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Nomor telepon'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              controller.updateAddress(addressCtrl.text, phoneCtrl.text);
              Get.back();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: AppTextStyles.headlineSm.copyWith(color: AppColors.primary),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.marginMobile),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Alamat pengiriman
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Alamat Pengiriman',
                                style: AppTextStyles.headlineSm,
                              ),
                              TextButton(
                                onPressed: () =>
                                    _showEditAddressDialog(context),
                                child: Text(
                                  'Ubah',
                                  style: AppTextStyles.labelMd.copyWith(
                                    color: AppColors.primaryContainer,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: AppColors.primaryContainer,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Obx(
                                  () => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.recipientName.value,
                                        style: AppTextStyles.bodyMd.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        controller.address.value,
                                        style: AppTextStyles.bodyMd.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        controller.phone.value,
                                        style: AppTextStyles.labelMd.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadius.def),
                            child: Container(
                              height: 110,
                              width: double.infinity,
                              color: AppColors.surfaceContainerLow,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned.fill(
                                    child: CustomPaint(
                                      painter: _MapGridPainter(),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.location_pin,
                                    color: AppColors.primaryContainer,
                                    size: 36,
                                  ),
                                  Positioned(
                                    left: 8,
                                    bottom: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceContainerLowest
                                            .withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      // BUNGKUS DENGAN OBX AGAR REAKTIF
                                      child: Obx(
                                        () => Text(
                                          // Menampilkan koordinat dinamis dengan 4 angka di belakang koma
                                          'Koordinat GPS: [${controller.lat.value.toStringAsFixed(4)}, ${controller.lng.value.toStringAsFixed(4)}]',
                                          style: AppTextStyles.labelSm.copyWith(
                                            color: AppColors.onSurfaceVariant,
                                          ),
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
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Pilihan pengiriman
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pilihan Pengiriman',
                            style: AppTextStyles.headlineSm,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Obx(
                            () => Column(
                              children: List.generate(
                                controller.deliveryOptions.length,
                                (index) {
                                  final option =
                                      controller.deliveryOptions[index];
                                  final selected =
                                      controller.selectedDelivery.value ==
                                      index;
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: AppSpacing.sm,
                                    ),
                                    child: GestureDetector(
                                      onTap: () =>
                                          controller.selectDelivery(index),
                                      child: Container(
                                        padding: const EdgeInsets.all(
                                          AppSpacing.md,
                                        ),
                                        decoration: BoxDecoration(
                                          color: selected
                                              ? AppColors.surfaceContainerLow
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.def,
                                          ),
                                          border: Border.all(
                                            color: selected
                                                ? AppColors.primaryContainer
                                                : AppColors.surfaceVariant,
                                            width: selected ? 2 : 1,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Radio<int>(
                                              value: index,
                                              groupValue: controller
                                                  .selectedDelivery
                                                  .value,
                                              onChanged: (v) =>
                                                  controller.selectDelivery(v!),
                                              activeColor:
                                                  AppColors.primaryContainer,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    option['name'] as String,
                                                    style: AppTextStyles.bodyMd
                                                        .copyWith(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                  Text(
                                                    option['eta'] as String,
                                                    style: AppTextStyles.labelMd
                                                        .copyWith(
                                                          color: AppColors
                                                              .onSurfaceVariant,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text(
                                              Formatters.rupiah(
                                                option['price'] as double,
                                              ),
                                              style: AppTextStyles.bodyMd
                                                  .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Metode pembayaran
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Metode Pembayaran',
                            style: AppTextStyles.headlineSm,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Obx(
                            () => Column(
                              children: List.generate(
                                controller.paymentMethods.length,
                                (index) {
                                  final method =
                                      controller.paymentMethods[index];
                                  final icons = [
                                    Icons.account_balance_wallet_outlined,
                                    Icons.account_balance_outlined,
                                    Icons.payments_outlined,
                                  ];
                                  return Column(
                                    children: [
                                      RadioListTile<String>(
                                        value: method,
                                        groupValue:
                                            controller.selectedPayment.value,
                                        onChanged: (v) =>
                                            controller.selectPayment(v!),
                                        activeColor: AppColors.primaryContainer,
                                        contentPadding: EdgeInsets.zero,
                                        title: Row(
                                          children: [
                                            Icon(
                                              icons[index],
                                              color: AppColors.onSurfaceVariant,
                                              size: 20,
                                            ),
                                            const SizedBox(
                                              width: AppSpacing.md,
                                            ),
                                            Expanded(
                                              child: Text(
                                                method,
                                                style: AppTextStyles.bodyMd,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (index !=
                                          controller.paymentMethods.length - 1)
                                        const Divider(
                                          color: AppColors.surfaceVariant,
                                          height: 1,
                                        ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Ringkasan pesanan
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ringkasan Pesanan',
                            style: AppTextStyles.headlineSm,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Obx(
                            () => Column(
                              children: [
                                ...controller.cartController.items.map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${item.product.name} x${item.quantity}',
                                          style: AppTextStyles.bodyMd.copyWith(
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                        ),
                                        Text(
                                          Formatters.rupiah(item.subtotal),
                                          style: AppTextStyles.bodyMd.copyWith(
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Ongkos Kirim',
                                        style: AppTextStyles.bodyMd.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                      Text(
                                        Formatters.rupiah(
                                          controller.deliveryPrice,
                                        ),
                                        style: AppTextStyles.bodyMd.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Biaya Layanan',
                                      style: AppTextStyles.bodyMd.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                    Text(
                                      Formatters.rupiah(
                                        CartController.biayaLayanan,
                                      ),
                                      style: AppTextStyles.bodyMd.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: AppSpacing.md,
                                  ),
                                  child: Divider(
                                    color: AppColors.surfaceVariant,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total Pembayaran',
                                      style: AppTextStyles.headlineSm,
                                    ),
                                    Text(
                                      Formatters.rupiah(controller.total),
                                      style: AppTextStyles.headlineSm.copyWith(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Sticky bottom bar
            Container(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.md,
                AppSpacing.marginMobile,
                AppSpacing.md + MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                border: const Border(
                  top: BorderSide(color: AppColors.surfaceVariant),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: AppTextStyles.labelMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      Obx(
                        () => Text(
                          Formatters.rupiah(controller.total),
                          style: AppTextStyles.headlineMd.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Obx(
                    () => ElevatedButton(
                      onPressed: controller.isPlacingOrder.value
                          ? null
                          : controller.placeOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        minimumSize: const Size(180, 52),
                      ),
                      child: controller.isPlacingOrder.value
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Text('Buat Pesanan'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: child,
    );
  }
}

/// Grid sederhana sebagai representasi peta (tanpa dependensi maps eksternal).
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.surfaceVariant
      ..strokeWidth = 1;
    const gap = 20.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
