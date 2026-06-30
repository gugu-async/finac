import 'package:intl/intl.dart';

class AppUtils {
  String moneyFormatter(int value) => NumberFormat.decimalPatternDigits(
    locale: 'en_us',
    decimalDigits: 2,
  ).format(value);
}
