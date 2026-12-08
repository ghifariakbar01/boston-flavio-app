import 'package:intl/intl.dart';

extension NumberExt on int {
  String get inRupiah {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return formatter.format(this);
  }
}
