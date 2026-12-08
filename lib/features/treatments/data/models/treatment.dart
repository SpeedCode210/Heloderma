import 'package:flutter/material.dart';

/// Plain in-memory model. Replace the storage later with your local database
/// (add toMap / fromMap here when you do).
class Treatment {
  String medication;

  /// Number only (e.g. "20", "850"). The unit is always mg.
  String dose;

  /// Days between two doses: 1 = every day, 7 = once a week...
  int periodDays;

  List<String> times;
  String condition;
  DateTime startDate;

  /// null = lifetime treatment.
  DateTime? endDate;
  bool remind;

  /// Status of each dose of the current period, same order as [times]:
  /// 'pending' | 'taken' | 'missed'.
  List<String> doseStatus;

  /// Status of the 6 previous days (oldest first), shown in the detail page.
  List<String> history;

  Treatment({
    required this.medication,
    required this.dose,
    required this.periodDays,
    required this.times,
    required this.condition,
    required this.startDate,
    this.endDate,
    this.remind = true,
    List<String>? doseStatus,
    List<String>? history,
  })  : doseStatus = doseStatus ?? List.filled(times.length, 'pending'),
        history = history ?? List.filled(6, 'pending');

  static const Map<int, String> periods = {
    1: 'Every day',
    2: 'Every 2 days',
    3: 'Every 3 days',
    7: 'Once a week',
    14: 'Every 2 weeks',
    30: 'Once a month',
  };

  String get periodLabel => periods[periodDays] ?? 'Every $periodDays days';

  String get details => '$dose mg · $periodLabel · ${times.join(', ')}';

  /// Call after [times] changed so there is one status per dose.
  void syncDoses() {
    if (doseStatus.length != times.length) {
      doseStatus = List.filled(times.length, 'pending');
    }
  }

  bool isDueOn(DateTime day) {
    final d = DateTime.utc(day.year, day.month, day.day);
    final s = DateTime.utc(startDate.year, startDate.month, startDate.day);
    if (d.isBefore(s)) return false;
    if (endDate != null) {
      final e = DateTime.utc(endDate!.year, endDate!.month, endDate!.day);
      if (d.isAfter(e)) return false;
    }
    return d.difference(s).inDays % periodDays == 0;
  }

  /// First day after [day] where a dose is due, or null if the treatment ended.
  DateTime? nextDueAfter(DateTime day) {
    for (int i = 1; i <= 400; i++) {
      final d = DateUtils.addDaysToDate(day, i);
      if (isDueOn(d)) return d;
    }
    return null;
  }

  static String formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
