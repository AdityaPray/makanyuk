import '../models/user_profile_model.dart';
import '../supabase/supa_service.dart';

class ProfileRepository {
  final _table = SupaService.client.from('profiles');

  Future<UserProfileModel> getMyProfile() async {
    final userId = SupaService.currentUser!.id;
    final data = await _table.select().eq('id', userId).single();
    return UserProfileModel.fromMap(data);
  }

  /// Semua user (dipakai Admin Panel untuk kelola/naikkan role).
  Future<List<UserProfileModel>> getAllUsers() async {
    final data = await _table.select().order('created_at', ascending: false);
    return (data as List)
        .map((e) => UserProfileModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateRole(String userId, String role) async {
    await _table.update({'role': role}).eq('id', userId);
  }

  Future<void> updateMyProfile({
    String? fullName,
    String? phone,
    String? address,
  }) async {
    final userId = SupaService.currentUser!.id;
    final updates = <String, dynamic>{};
    if (fullName != null) updates['full_name'] = fullName;
    if (phone != null) updates['phone'] = phone;
    if (address != null) updates['address'] = address;
    if (updates.isEmpty) return;
    await _table.update(updates).eq('id', userId);
  }
}
