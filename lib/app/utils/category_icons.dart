import 'package:flutter/material.dart';

/// Memetakan string `icon` yang tersimpan di kolom `categories.icon`
/// (diisi bebas oleh admin) ke IconData Material terdekat.
/// Kalau tidak dikenali, fallback ke ikon restoran umum.
IconData categoryIconFromName(String icon) {
  switch (icon) {
    case 'rice_bowl':
      return Icons.rice_bowl;
    case 'set_meal':
      return Icons.set_meal;
    case 'ramen_dining':
      return Icons.ramen_dining;
    case 'local_cafe':
      return Icons.local_cafe;
    case 'bakery_dining':
      return Icons.bakery_dining;
    case 'fastfood':
      return Icons.fastfood;
    case 'icecream':
      return Icons.icecream;
    case 'local_pizza':
      return Icons.local_pizza;
    default:
      return Icons.restaurant;
  }
}
