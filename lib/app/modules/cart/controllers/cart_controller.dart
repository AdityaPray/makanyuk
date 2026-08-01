import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/product_model.dart';

/// CartController didaftarkan sebagai `permanent` di InitialBinding
/// agar keranjang tidak hilang saat berpindah halaman (Home <-> Detail <-> Cart).
class CartController extends GetxController {
  final items = <CartItemModel>[].obs;

  static const double ongkosKirim = 8000;
  static const double biayaLayanan = 2000;

  int get totalItemCount =>
      items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold(0, (sum, item) => sum + item.subtotal);

  double get total =>
      items.isEmpty ? 0 : subtotal + ongkosKirim + biayaLayanan;

  void addProduct(ProductModel product, {int quantity = 1, String note = ''}) {
    final index = items.indexWhere((e) => e.product.id == product.id);
    if (index >= 0) {
      items[index].quantity += quantity;
      items.refresh();
    } else {
      items.add(CartItemModel(product: product, quantity: quantity, note: note));
    }
    Get.snackbar(
      'Ditambahkan ke keranjang',
      '${product.name} berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  void incrementItem(String productId) {
    final index = items.indexWhere((e) => e.product.id == productId);
    if (index >= 0) {
      items[index].quantity++;
      items.refresh();
    }
  }

  void decrementItem(String productId) {
    final index = items.indexWhere((e) => e.product.id == productId);
    if (index >= 0) {
      if (items[index].quantity > 1) {
        items[index].quantity--;
        items.refresh();
      } else {
        items.removeAt(index);
      }
    }
  }

  void removeItem(String productId) {
    items.removeWhere((e) => e.product.id == productId);
  }

  void clearCart() {
    items.clear();
  }

  int quantityOf(String productId) {
    final index = items.indexWhere((e) => e.product.id == productId);
    return index >= 0 ? items[index].quantity : 0;
  }
}
