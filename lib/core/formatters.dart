import 'package:intl/intl.dart';

String pad2(int value) => value.toString().padLeft(2, '0');

/// "YYYY-MM-DD"
String dateKeyOf(DateTime date) =>
    '${date.year}-${pad2(date.month)}-${pad2(date.day)}';

DateTime parseDateKey(String dateKey) {
  final parts = dateKey.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1], parts[2]);
}

String addDaysToKey(String dateKey, int days) {
  final date = parseDateKey(dateKey);
  return dateKeyOf(DateTime(date.year, date.month, date.day + days));
}

String addMonthsToKey(String dateKey, int months) {
  final date = parseDateKey(dateKey);
  final first = DateTime(date.year, date.month + months, 1);
  final lastDay = DateTime(first.year, first.month + 1, 0).day;
  return dateKeyOf(
    DateTime(first.year, first.month, date.day.clamp(1, lastDay).toInt()),
  );
}

int daysInMonth(String monthKey) {
  final parts = monthKey.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1] + 1, 0).day;
}

int weekdayOf(String dateKey) => parseDateKey(dateKey).weekday % 7;

bool isFridayKey(String dateKey) =>
    parseDateKey(dateKey).weekday == DateTime.friday;

String mondayOfWeek(String dateKey) {
  final date = parseDateKey(dateKey);
  return dateKeyOf(date.subtract(Duration(days: date.weekday - 1)));
}

bool isValidMonthKey(String? value) {
  if (value == null || !RegExp(r'^\d{4}-\d{2}$').hasMatch(value)) {
    return false;
  }
  final month = int.parse(value.substring(5, 7));
  return month >= 1 && month <= 12;
}

String localeName(String locale) => locale == 'sv' ? 'sv_SE' : 'en_GB';

String formatShortDate(String dateKey, String locale) {
  final date = parseDateKey(dateKey);
  return DateFormat('d MMM', localeName(locale))
      .format(date)
      .replaceAll('.', '');
}

String formatWeekday(String dateKey, String locale) {
  final date = parseDateKey(dateKey);
  final value =
      DateFormat('EEE', localeName(locale)).format(date).replaceAll('.', '');
  return capitalize(value);
}

String formatLongWeekday(String dateKey, String locale) {
  final date = parseDateKey(dateKey);
  final value = DateFormat('EEEE', localeName(locale)).format(date);
  return capitalize(value);
}

String formatLongDate(String dateKey, String locale) {
  final date = parseDateKey(dateKey);
  final value = DateFormat('d MMMM yyyy', localeName(locale)).format(date);
  return capitalize(value);
}

String formatFullDate(String dateKey, String locale) {
  final date = parseDateKey(dateKey);
  final value = DateFormat('EEEE d MMMM yyyy', localeName(locale)).format(date);
  return capitalize(value);
}

String formatClockTime(DateTime wall) =>
    '${pad2(wall.hour)}:${pad2(wall.minute)}';

String formatMonthTitle(String monthKey, String locale) {
  final date = DateTime(
    int.parse(monthKey.substring(0, 4)),
    int.parse(monthKey.substring(5, 7)),
    1,
  );
  final value = DateFormat('MMMM yyyy', localeName(locale)).format(date);
  return capitalize(value);
}

String formatNumericDate(String dateKey) {
  final date = parseDateKey(dateKey);
  return '${pad2(date.day)}/${pad2(date.month)}/${date.year}';
}

String capitalize(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1);
}

String formatDurationFromSeconds(int totalSeconds) {
  final seconds = totalSeconds < 0 ? 0 : totalSeconds;
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  final s = seconds % 60;
  return '${pad2(h)}:${pad2(m)}:${pad2(s)}';
}

String formatDurationCompact(int totalSeconds, String locale) {
  final seconds = totalSeconds < 0 ? 0 : totalSeconds;
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  final hourLabel = locale == 'sv' ? 'tim' : 'hr';
  if (h > 0) return '$h $hourLabel $m min';
  return '$m min';
}

String formatNumber(num value, String locale) {
  return NumberFormat.decimalPattern(localeName(locale)).format(value);
}

String formatSek(num value, String locale) =>
    '${formatNumber(value, locale)} kr';

int campaignProgress(num current, num goal) {
  if (goal <= 0) return 0;
  return ((current / goal) * 100).round().clamp(0, 100).toInt();
}

String excerpt(String value, [int maxLength = 180]) {
  final text = value.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (text.length <= maxLength) return text;
  final cut = text.substring(0, maxLength);
  final lastSpace = cut.lastIndexOf(' ');
  return '${cut.substring(0, lastSpace > maxLength * 0.6 ? lastSpace : maxLength)}…';
}

String fill(String template, Map<String, Object?> values) {
  var result = template;
  values.forEach((key, value) {
    result = result.replaceAll('{$key}', '${value ?? ''}');
  });
  return result;
}
