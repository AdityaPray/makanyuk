
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_colors.dart';

import '../../../theme/app_dimens.dart';
import '../controllers/admin_products_controller.dart';

class AdminProductFormView extends GetView<AdminProductFormController> {
  const AdminProductFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(controller.isEditMode ? 'Edit Menu' : 'Tambah Menu'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.marginMobile),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Foto menu
              GestureDetector(
                onTap: controller.pickImage,
                child: Obx(() {
                  final picked = controller.pickedImage.value;
                  final existing = controller.existingImageUrl.value;
                  return Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      border: Border.all(color: AppColors.surfaceVariant),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: picked != null
                        ? Image.file(picked, fit: BoxFit.cover, width: double.infinity)
                        : existing.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: existing,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorWidget: (_, __, ___) => _pickPlaceholder(),
                              )
                            : _pickPlaceholder(),
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.lg),

              const Text('Nama Menu'),
              const SizedBox(height: 6),
              TextField(controller: controller.nameCtrl, decoration: const InputDecoration(hintText: 'Contoh: Nasi Goreng Spesial')),
              const SizedBox(height: AppSpacing.md),

              const Text('Deskripsi'),
              const SizedBox(height: 6),
              TextField(
                controller: controller.descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(hintText: 'Deskripsi singkat menu'),
              ),
              const SizedBox(height: AppSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Harga (Rp)'),
                        const SizedBox(height: 6),
                        TextField(
                          controller: controller.priceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(hintText: '25000'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Estimasi Waktu'),
                        const SizedBox(height: 6),
                        TextField(
                          controller: controller.prepTimeCtrl,
                          decoration: const InputDecoration(hintText: '20-30 mnt'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              const Text('Kategori'),
              const SizedBox(height: 6),
              Obx(() {
                final categoriesController = Get.find<AdminProductsController>();
                return DropdownButtonFormField<String>(
                  value: controller.selectedCategoryId.value,
                  decoration: const InputDecoration(),
                  hint: const Text('Pilih kategori'),
                  items: categoriesController.categories
                      .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                      .toList(),
                  onChanged: (value) => controller.selectedCategoryId.value = value,
                );
              }),
              const SizedBox(height: AppSpacing.md),

              Obx(
                () => SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Tampilkan ke pelanggan'),
                  subtitle: const Text('Nonaktifkan untuk menyembunyikan menu sementara'),
                  activeColor: AppColors.primary,
                  value: controller.isActive.value,
                  onChanged: (v) => controller.isActive.value = v,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              Obx(
                () => ElevatedButton(
                  onPressed: controller.isSaving.value ? null : controller.save,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  child: controller.isSaving.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                        )
                      : Text(controller.isEditMode ? 'Simpan Perubahan' : 'Tambah Menu'),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pickPlaceholder() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add_a_photo_outlined, size: 36, color: AppColors.outline),
          SizedBox(height: 8),
          Text('Ketuk untuk pilih foto', style: TextStyle(color: AppColors.outline)),
        ],
      ),
    );
  }
}
