import 'package:intl/intl.dart';

class DateFormatter {
  static String formattedDate(DateTime dateTime,
      {String pattern = "dd MMM yyyy"}) {
    return DateFormat(pattern).format(dateTime);
  }
}
