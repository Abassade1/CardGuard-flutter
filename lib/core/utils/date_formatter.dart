import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static String monthDay(DateTime date) => DateFormat.MMMd().format(date);

  static String fullDate(DateTime date) => DateFormat.yMMMd().format(date);

  static String monthYear(DateTime date) => DateFormat.yMMM().format(date);

  static String monthAbbr(DateTime date) => DateFormat.MMM().format(date);

  static String relative(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} weeks ago';
    return fullDate(date);
  }

  static String daysUntil(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = target.difference(today).inDays;

    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    if (diff < 0) return '${-diff} days ago';
    return 'In $diff days';
  }

  static String yearsSince(DateTime date) {
    final now = DateTime.now();
    final years = now.year - date.year;
    if (years == 0) return 'Less than a year';
    if (years == 1) return '1 year';
    return '$years years';
  }
}
