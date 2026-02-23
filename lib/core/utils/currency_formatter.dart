import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _poundFormat = NumberFormat.currency(
    symbol: '£',
    decimalDigits: 2,
  );

  static final NumberFormat _poundFormatNoDecimals = NumberFormat.currency(
    symbol: '£',
    decimalDigits: 0,
  );

  static String format(double amount) {
    if (amount % 1 == 0) {
      return _poundFormatNoDecimals.format(amount);
    }
    return _poundFormat.format(amount);
  }

  static String formatWithDecimals(double amount) {
    return _poundFormat.format(amount);
  }

  static double? parse(String formattedString) {
    try {
      final sanitized = formattedString.replaceAll('£', '').replaceAll(',', '');
      return double.parse(sanitized);
    } catch (e) {
      return null;
    }
  }
}
