import 'package:intl/intl.dart';

final _currency = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 0,
);
final _currencyWithDecimals = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 2,
);
final _dayMonthTime = DateFormat('EEE, d MMM • hh:mm a');
final _dayMonth = DateFormat('d MMM yyyy');

String formatCurrency(double amount, {bool compact = true}) {
  if (compact) {
    return _currency.format(amount);
  }
  return _currencyWithDecimals.format(amount);
}

String formatRideDate(DateTime date) => _dayMonth.format(date);

String formatSchedule(DateTime dateTime) => _dayMonthTime.format(dateTime);
