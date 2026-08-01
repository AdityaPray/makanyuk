import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/account_controller.dart';

class AccountView extends GetView<AccountController> {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Akun', style: AppTextStyles.headlineSm)),
      body: RefreshIndicator(
        onRefresh: controller.loadProfile,
        child: Obx(() {
          final profile = controller.profile.value;
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.marginMobile),
            children: [
              if (controller.isLoading.value && profile == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: CircularProgressIndicator()),
                )
              else
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.surfaceContainerLow,
                      child: Icon(Icons.person, size: 32, color: AppColors.outline),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (profile?.fullName.isNotEmpty ?? false) ? profile!.fullName : 'Pengguna MakanYuk',
                            style: AppTextStyles.headlineSm,
                          ),
                          Text(profile?.email ?? '-',
                              style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: AppSpacing.xl),
              const _AccountTile(icon: Icons.favorite_outline, label: 'Favorit'),
              const _AccountTile(icon: Icons.location_on_outlined, label: 'Alamat Pengiriman'),
              const _AccountTile(icon: Icons.local_offer_outlined, label: 'Promo'),
              const _AccountTile(icon: Icons.info_outline, label: 'Tentang Kami'),
              const _AccountTile(icon: Icons.settings_outlined, label: 'Pengaturan'),
              const SizedBox(height: AppSpacing.md),
              _AccountTile(
                icon: Icons.logout,
                label: 'Keluar',
                color: AppColors.error,
                onTap: () => Get.find<AuthController>().logout(),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const _AccountTile({required this.icon, required this.label, this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap ?? () {},
      leading: Icon(icon, color: color ?? AppColors.primary),
      title: Text(label, style: AppTextStyles.bodyMd.copyWith(color: color ?? AppColors.onSurface)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
    );
  }
}
