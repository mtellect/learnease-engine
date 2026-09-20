import 'package:intl/intl.dart';

/// Date helpers shared across features.
///
/// Server collection endpoints accept a `day` key in `yyyy-MM-dd`, so any
/// page that queries "today" (or any other day) must format identically.
/// Keep that format here instead of repeating `DateFormat('yyyy-MM-dd')`
/// in widgets.
extension DateExt on DateTime {
  /// API day key (`yyyy-MM-dd`) used by the `day` query parameter on
  /// server collection endpoints (e.g. `getStudentSessions(day: …)`).
  String get apiDayKey => DateFormat('yyyy-MM-dd').format(this);

  /// Short display date, e.g. `23 Sep`.
  String get shortDate => DateFormat('d MMM').format(this);

  /// Medium display date, e.g. `23 Sep 2026`.
  String get mediumDate => DateFormat('d MMM yyyy').format(this);

  /// Midnight of this date (local time) — for day-boundary comparisons
  /// such as "is this due date in the past?".
  DateTime get dateOnly => DateTime(year, month, day);

  /// True when [other] falls on the same calendar day as this date.
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// True when this date falls on today's calendar day (local time).
  bool get isToday => isSameDay(DateTime.now());
}

/// Convenience access to today's API day key: `DateTime.now().apiDayKey`.
String get todayApiDayKey => DateTime.now().apiDayKey;
