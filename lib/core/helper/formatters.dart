import 'package:intl/intl.dart';

class Formatters {
  static final _compact = NumberFormat.compactCurrency(symbol: '\$', decimalDigits: 2);
  static final _currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final _supply = NumberFormat.compact();

  static String money(double value) => value >= 1000 ? _compact.format(value) : _currency.format(value);
  static String supply(double value) => _supply.format(value);
  static String percent(double value) => '${value >= 0 ? '+' : ''}${value.toStringAsFixed(2)}%';
}
