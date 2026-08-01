import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product_model.dart';
import '../supabase/supa_service.dart';

class ProductRepository {
  final _table = SupaService.client.from('products');
  static const _bucket = 'product-images';

  /// Ambil semua produk aktif (dipakai di sisi customer).
  /// Join ke `categories` supaya nama kategori ikut terbawa.
  Future<List<ProductModel>> getActiveProducts() async {
    final data = await _table
        .select('*, categories(name)')
        .eq('is_active', true)
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => ProductModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  /// Ambil semua produk termasuk yang non-aktif (dipakai di Admin Panel).
  Future<List<ProductModel>> getAllForAdmin() async {
    final data = await _table
        .select('*, categories(name)')
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => ProductModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  /// Upload foto menu dari galeri/kamera HP ke Supabase Storage,
  /// mengembalikan public URL untuk disimpan ke kolom image_url.
  Future<String> uploadImage(File file) async {
    final ext = file.path.split('.').last;
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.$ext';
    await SupaService.client.storage.from(_bucket).upload(
          fileName,
          file,
          fileOptions: const FileOptions(upsert: true),
        );
    return SupaService.client.storage.from(_bucket).getPublicUrl(fileName);
  }

  Future<void> create(ProductModel product) async {
    await _table.insert(product.toInsertMap());
  }

  Future<void> update(String id, ProductModel product) async {
    await _table.update(product.toInsertMap()).eq('id', id);
  }

  Future<void> toggleActive(String id, bool isActive) async {
    await _table.update({'is_active': isActive}).eq('id', id);
  }

  Future<void> delete(String id) async {
    await _table.delete().eq('id', id);
  }
}
