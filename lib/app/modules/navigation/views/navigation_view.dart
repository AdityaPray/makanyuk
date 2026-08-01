import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../../../widgets/app_drawer.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/views/cart_view.dart';
import '../../home/views/home_view.dart';
import '../../product_list/bindings/product_list_binding.dart';
import '../../product_list/views/product_list_view.dart';
import '../../orders/views/orders_view.dart';
import '../../account/views/account_view.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends GetView<NavigationController> {
  const NavigationView({super.key});

  @override
  Widget build(BuildContext context) {
    // Pastikan ProductListController tersedia untuk tab Kategori
    ProductListBinding().dependencies();

    final cart = Get.find<CartController>();

    final pages = const [
      HomeView(),
      ProductListView(),
      CartView(),
      OrdersView(),
      AccountView(),
    ];

    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.background,
        drawer: controller.currentIndex.value == 0 ? const AppDrawer() : null,
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLowest,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 24, offset: const Offset(0, -4)),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.sm),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: Icons.home,
                    label: 'Beranda',
                    index: 0,
                    currentIndex: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: Icons.grid_view_rounded,
                    label: 'Kategori',
                    index: 1,
                    currentIndex: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: Icons.shopping_cart_outlined,
                    label: 'Keranjang',
                    index: 2,
                    currentIndex: controller.currentIndex.value,
                    onTap: controller.changeTab,
                    badgeCount: cart.totalItemCount,
                  ),
                  _NavItem(
                    icon: Icons.receipt_long_outlined,
                    label: 'Pesanan',
                    index: 3,
                    currentIndex: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                  _NavItem(
                    icon: Icons.person_outline,
                    label: 'Akun',
                    index: 4,
                    currentIndex: controller.currentIndex.value,
                    onTap: controller.changeTab,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int badgeCount;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final active = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryFixed : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: active ? AppColors.primary : AppColors.onSurfaceVariant,
                ),
                if (badgeCount > 0)
                  Positioned(
                    top: -4,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                      constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                      child: Text(
                        '$badgeCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTextStyles.labelSm.copyWith(
                color: active ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
