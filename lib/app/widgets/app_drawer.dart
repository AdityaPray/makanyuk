import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_dimens.dart';
import '../modules/navigation/controllers/navigation_controller.dart';
import '../modules/auth/controllers/auth_controller.dart';

/// Drawer navigasi utama — profil user + daftar menu.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavigationController>();

    return Drawer(
      backgroundColor: AppColors.surfaceContainerLowest,
      width: MediaQuery.of(context).size.width * 0.8,
      child: SafeArea(
        child: Column(
          children: [
            // Profil user
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
              ),
              child: Row(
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
                        Text('Budi Santoso', style: AppTextStyles.headlineSm),
                        Text('budi.santoso@email.com',
                            style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Menu list
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md, horizontal: AppSpacing.sm),
                children: [
                  _DrawerItem(icon: Icons.person_outline, label: 'Profil', onTap: () => Get.back()),
                  _DrawerItem(
                    icon: Icons.home,
                    filled: true,
                    label: 'Beranda',
                    active: true,
                    onTap: () {
                      nav.changeTab(0);
                      Get.back();
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.grid_view_outlined,
                    label: 'Kategori',
                    onTap: () {
                      nav.changeTab(1);
                      Get.back();
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.shopping_cart_outlined,
                    label: 'Keranjang',
                    onTap: () {
                      nav.changeTab(2);
                      Get.back();
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.receipt_long_outlined,
                    label: 'Pesanan Saya',
                    onTap: () {
                      nav.changeTab(3);
                      Get.back();
                    },
                  ),
                  _DrawerItem(icon: Icons.favorite_outline, label: 'Favorit', onTap: () => Get.back()),
                  _DrawerItem(icon: Icons.location_on_outlined, label: 'Alamat Pengiriman', onTap: () => Get.back()),
                  _DrawerItem(icon: Icons.local_offer_outlined, label: 'Promo', onTap: () => Get.back()),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.sm, horizontal: AppSpacing.md),
                    child: Divider(color: AppColors.surfaceVariant),
                  ),
                  _DrawerItem(icon: Icons.info_outline, label: 'Tentang Kami', onTap: () => Get.back()),
                  _DrawerItem(icon: Icons.settings_outlined, label: 'Pengaturan', onTap: () => Get.back()),
                ],
              ),
            ),
            // Logout
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.marginMobile),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.surfaceVariant)),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.def),
                onTap: () => Get.find<AuthController>().logout(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                  child: Row(
                    children: [
                      const Icon(Icons.logout, color: AppColors.error),
                      const SizedBox(width: AppSpacing.lg),
                      Text('Keluar', style: AppTextStyles.labelMd.copyWith(color: AppColors.error)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final bool filled;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.def),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryFixed : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.def),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: AppSpacing.lg),
            Text(
              label,
              style: AppTextStyles.labelMd.copyWith(
                color: active ? AppColors.primary : AppColors.onSurface,
                fontWeight: active ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
