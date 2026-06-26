import 'package:intl/intl.dart';

abstract final class CurrencyFormatter {
  static final _format = NumberFormat.currency(
    locale: 'en_CA',
    symbol: r'$',
    decimalDigits: 2,
  );

  static String formatCad(double amount) => _format.format(amount);

  static String semanticCad(double amount) {
    final dollars = amount.truncate();
    final cents = ((amount - dollars) * 100).round();
    if (cents == 0) return '$dollars dollars Canadian';
    return '$dollars dollars and $cents cents Canadian';
  }
}
