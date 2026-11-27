import 'package:intl/intl.dart';

extension DateTimeX on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isPast => toLocal().isBefore(DateTime.now());

  DateTime get startOfDay => DateTime(year, month, day);

  String formatDate([String pattern = 'MMM d, y']) =>
      DateFormat(pattern).format(this);

  String formatTime([String pattern = 'h:mm a']) =>
      DateFormat(pattern).format(this);

  String timeAgo() {
    final difference = DateTime.now().difference(this);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m ago';
    if (difference.inDays < 1) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return formatDate();
  }
}
