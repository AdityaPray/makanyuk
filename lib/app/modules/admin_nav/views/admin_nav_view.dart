import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../admin_products/views/admin_products_view.dart';
import '../../admin_categories/views/admin_categories_view.dart';
import '../../admin_orders/views/admin_orders_view.dart';
import '../../admin_users/views/admin_users_view.dart';
import '../controllers/admin_nav_controller.dart';

class AdminNavView extends GetView<AdminNavController> {
  const AdminNavView({super.key});

  static const _titles = ['Kelola Menu', 'Kategori', 'Pesanan Masuk', 'Pengguna'];

  @override
  Widget build(BuildContext context) {
    final pages = const [
      AdminProductsView(),
      AdminCategoriesView(),
      AdminOrdersView(),
      AdminUsersView(),
    ];

    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(_titles[controller.currentIndex.value], style: AppTextStyles.headlineSm),
          backgroundColor: AppColors.surface,
          actions: [
            IconButton(
              tooltip: 'Keluar',
              onPressed: () {
                if (Get.isRegistered<AuthController>()) {
                  Get.find<AuthController>().logout();
                } else {
                  Get.offAllNamed(Routes.login);
                }
              },
              icon: const Icon(Icons.logout, color: AppColors.error),
            ),
          ],
        ),
        body: IndexedStack(index: controller.currentIndex.value, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.changeTab,
          backgroundColor: AppColors.surfaceContainerLowest,
          indicatorColor: AppColors.primaryFixed,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.restaurant_menu_outlined), selectedIcon: Icon(Icons.restaurant_menu), label: 'Menu'),
            NavigationDestination(icon: Icon(Icons.category_outlined), selectedIcon: Icon(Icons.category), label: 'Kategori'),
            NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Pesanan'),
            NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Pengguna'),
          ],
        ),
      ),
    );
  }
}
