import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final NumberFormat _rupiah = NumberFormat.decimalPattern('id_ID');

  /// Format angka menjadi "Rp 25.000"
  static String rupiah(num value) {
    return 'Rp ${_rupiah.format(value)}';
  }
}
