import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/user_profile_model.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_dimens.dart';
import '../controllers/admin_users_controller.dart';

class AdminUsersView extends GetView<AdminUsersController> {
  const AdminUsersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: controller.loadUsers,
        child: Obx(() {
          if (controller.isLoading.value && controller.users.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.users.isEmpty) {
            return ListView(
              children: const [
                SizedBox(height: 120),
                Center(child: Icon(Icons.people_outline, size: 56, color: AppColors.outline)),
                SizedBox(height: 12),
                Center(child: Text('Belum ada pengguna terdaftar.')),
              ],
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            itemCount: controller.users.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final user = controller.users[index];
              return _UserTile(user: user, controller: controller);
            },
          );
        }),
      ),
    );
  }
}

class _UserTile extends StatelessWidget {
  final UserProfileModel user;
  final AdminUsersController controller;

  const _UserTile({required this.user, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          backgroundColor: user.isAdmin ? AppColors.primaryFixed : AppColors.surfaceContainerLow,
          child: Icon(
            user.isAdmin ? Icons.admin_panel_settings : Icons.person,
            color: user.isAdmin ? AppColors.primary : AppColors.outline,
            size: 20,
          ),
        ),
        title: Text(
          user.fullName.isEmpty ? '(Tanpa nama)' : user.fullName,
          style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(user.email, style: AppTextStyles.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
        trailing: FilterChip(
          label: Text(user.isAdmin ? 'Admin' : 'Customer'),
          selected: user.isAdmin,
          selectedColor: AppColors.primaryFixed,
          labelStyle: AppTextStyles.labelSm.copyWith(
            color: user.isAdmin ? AppColors.primary : AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
          onSelected: (_) => controller.toggleRole(user),
        ),
      ),
    );
  }
}
