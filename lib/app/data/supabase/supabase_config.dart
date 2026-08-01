/// Konfigurasi koneksi Supabase.
///
/// CARA ISI:
/// 1. Buka https://supabase.com → buat project baru (gratis).
/// 2. Buka Project Settings → API.
/// 3. Salin "Project URL" ke [supabaseUrl].
/// 4. Salin "anon public" key ke [supabaseAnonKey].
/// 5. Jalankan isi file supabase/schema.sql di SQL Editor project-mu.
///
/// JANGAN commit anon key ke repo publik jika project bersifat sensitif —
/// untuk skripsi/demo biasanya aman karena anon key memang didesain
/// untuk dipakai di sisi client dan dibatasi oleh Row Level Security.
class SupabaseConfig {
  SupabaseConfig._();

  static const String supabaseUrl = 'https://hzpbjyzkmuiwfxrkqyjj.supabase.co';
  static const String supabaseAnonKey = 'sb_publishable_CeIBh3yzzJKyj8N0EJWB_w_ndH9_MtV';
}
