import '../models/category_model.dart';
import '../supabase/supa_service.dart';

class CategoryRepository {
  final _table = SupaService.client.from('categories');

  Future<List<CategoryModel>> getAll() async {
    final data = await _table.select().order('name');
    return (data as List)
        .map((e) => CategoryModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> create(String name, {String icon = 'restaurant'}) async {
    await _table.insert({'name': name, 'icon': icon});
  }

  Future<void> update(String id, String name, {String icon = 'restaurant'}) async {
    await _table.update({'name': name, 'icon': icon}).eq('id', id);
  }

  Future<void> delete(String id) async {
    await _table.delete().eq('id', id);
  }
}
