import 'package:intl/intl.dart';

final _inrFormat = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 0,
);

String formatInr(num? value) => _inrFormat.format(value ?? 0);

String mapAssetImage(String? apiUrl) {
  if (apiUrl == null || apiUrl.isEmpty) return 'assets/images/choco-chunk.jpg';
  if (apiUrl.startsWith('/images/')) {
    return 'assets$apiUrl';
  }
  return 'assets/images/choco-chunk.jpg';
}
