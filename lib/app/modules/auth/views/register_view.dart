import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final nameCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Text('Buat Akun Baru', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              const Text('Daftar sebagai pelanggan MakanYuk.'),
              const SizedBox(height: 24),
              const Text('Nama Lengkap'),
              const SizedBox(height: 6),
              TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Nama kamu')),
              const SizedBox(height: 16),
              const Text('Email'),
              const SizedBox(height: 6),
              TextField(
                controller: controller.emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(hintText: 'contoh@email.com'),
              ),
              const SizedBox(height: 16),
              const Text('Kata Sandi'),
              const SizedBox(height: 6),
              Obx(
                () => TextField(
                  controller: controller.passwordCtrl,
                  obscureText: controller.obscurePassword.value,
                  decoration: InputDecoration(
                    hintText: 'Minimal 6 karakter',
                    suffixIcon: IconButton(
                      onPressed: controller.togglePasswordVisibility,
                      icon: Icon(controller.obscurePassword.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () => controller.register(
                            nameCtrl.text,
                            controller.emailCtrl.text,
                            controller.passwordCtrl.text,
                          ),
                  child: controller.isLoading.value
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                        )
                      : const Text('Daftar'),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => Get.back(),
                  child: const Text('Sudah punya akun? Masuk'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
