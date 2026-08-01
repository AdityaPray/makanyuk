import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../routes/app_routes.dart';
import '../controllers/auth_controller.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Gambar hero makanan di bagian atas
              Stack(
                children: [
                  SizedBox(
                    height: 220,
                    width: double.infinity,
                    child: CachedNetworkImage(
                      imageUrl:
                          'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?q=80&w=1000&auto=format&fit=crop',
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) =>
                          Container(color: AppColors.surfaceContainerLow),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppColors.background.withOpacity(0.95),
                            AppColors.background,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.marginMobile,
                  0,
                  AppSpacing.marginMobile,
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.restaurant_menu, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text('MakanYuk', style: AppTextStyles.headlineMd.copyWith(color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Halo, Pecinta Kuliner!',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headlineLgMobile,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Masuk untuk menjelajahi ribuan menu lezat di sekitarmu.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    Text('Email', style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurface)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: controller.emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTextStyles.bodyLg,
                      decoration: InputDecoration(
                        hintText: 'contoh@email.com',
                        prefixIcon: const Icon(Icons.mail_outline, color: AppColors.onSurfaceVariant),
                        filled: true,
                        fillColor: AppColors.surfaceContainerLowest,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          borderSide: const BorderSide(color: AppColors.surfaceContainer),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          borderSide: const BorderSide(color: AppColors.surfaceContainer),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    Text('Kata Sandi', style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurface)),
                    const SizedBox(height: 6),
                    Obx(
                      () => TextField(
                        controller: controller.passwordCtrl,
                        obscureText: controller.obscurePassword.value,
                        style: AppTextStyles.bodyLg,
                        decoration: InputDecoration(
                          hintText: 'Masukkan kata sandi',
                          prefixIcon: const Icon(Icons.lock_outline, color: AppColors.onSurfaceVariant),
                          suffixIcon: IconButton(
                            onPressed: controller.togglePasswordVisibility,
                            icon: Icon(
                              controller.obscurePassword.value
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          filled: true,
                          fillColor: AppColors.surfaceContainerLowest,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            borderSide: const BorderSide(color: AppColors.surfaceContainer),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            borderSide: const BorderSide(color: AppColors.surfaceContainer),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Lupa Kata Sandi?',
                            style: AppTextStyles.labelMd.copyWith(color: AppColors.primaryContainer)),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),

                    Obx(
                      () => ElevatedButton(
                        onPressed: controller.isLoading.value ? null : controller.login,
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryContainer),
                        child: controller.isLoading.value
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation(Colors.white),
                                ),
                              )
                            : const Text('Masuk'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    const SizedBox(height: AppSpacing.lg),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Belum punya akun?',
                            style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                        TextButton(
                          onPressed: () => Get.toNamed(Routes.register),
                          child: Text('Daftar di sini',
                              style: AppTextStyles.labelMd.copyWith(color: AppColors.primaryContainer)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
