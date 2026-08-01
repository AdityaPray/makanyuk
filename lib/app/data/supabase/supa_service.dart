import 'package:supabase_flutter/supabase_flutter.dart';

/// Akses cepat ke Supabase client & user yang sedang login.
class SupaService {
  SupaService._();

  static SupabaseClient get client => Supabase.instance.client;

  static User? get currentUser => client.auth.currentUser;

  static bool get isLoggedIn => currentUser != null;
}
