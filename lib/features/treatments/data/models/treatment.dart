import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:heloderma/l10n/app_localizations.dart';

class Treatment {
  int? id;
  int? conditionId;
  String medication;
  String dose;
  int periodDays;
  List<String> times;
  String condition;
  DateTime startDate;
  DateTime? endDate;
  bool remind;
  DateTime createdAt;
  List<Map<String, dynamic>> today;
  List<String> history;

  Treatment({
    this.id,
    this.conditionId,
    required this.medication,
    required this.dose,
    required this.periodDays,
    required this.times,
    required this.condition,
    required this.startDate,
    this.endDate,
    this.remind = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       today = [],
       history = List.filled(6, 'pending');

  factory Treatment.fromMap(Map<String, dynamic> map) {
    return Treatment(
      id: map['id'],
      conditionId: map['condition_id'],
      medication: map['medication'],
      dose: map['dose'],
      periodDays: map['period_days'],
      times: List<String>.from(jsonDecode(map['times_json'])),
      condition: map['condition_title'] ?? '',
      startDate: DateTime.parse(map['start_date']),
      endDate: map['end_date'] == null ? null : DateTime.parse(map['end_date']),
      remind: map['remind'] == 1,
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'condition_id': conditionId,
      'medication': medication,
      'dose': dose,
      'period_days': periodDays,
      'times_json': jsonEncode(times),
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'remind': remind ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static const Map<int, String> periods = {
    1: 'Every day',
    2: 'Every 2 days',
    3: 'Every 3 days',
    7: 'Once a week',
    14: 'Every 2 weeks',
    30: 'Once a month',
  };

  static String periodLabelOf(AppLocalizations l10n, int days) => switch (days) {
        1 => l10n.periodEveryDay,
        2 => l10n.periodEvery2Days,
        3 => l10n.periodEvery3Days,
        7 => l10n.periodOnceAWeek,
        14 => l10n.periodEvery2Weeks,
        30 => l10n.periodOnceAMonth,
        _ => periods[days] ?? 'Every $days days',
      };

  String get periodLabel => periods[periodDays] ?? 'Every $periodDays days';

  String get details => '$dose mg · $periodLabel · ${times.join(', ')}';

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

  DateTime? nextDueAfter(DateTime day) {
    for (int i = 1; i <= 400; i++) {
      final d = DateUtils.addDaysToDate(day, i);
      if (isDueOn(d)) return d;
    }
    return null;
  }

  static TimeOfDay parseTime(String text) {
    final parts = text.split(' ');
    final hm = parts[0].split(':');
    int hour = int.parse(hm[0]) % 12;
    if (parts[1] == 'PM') hour += 12;
    return TimeOfDay(hour: hour, minute: int.parse(hm[1]));
  }

  DateTime doseTime(DateTime day, String time) {
    final t = parseTime(time);
    return DateTime(day.year, day.month, day.day, t.hour, t.minute);
  }

  static String timeLabel(DateTime d) {
    final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
    final minute = d.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${d.hour < 12 ? 'AM' : 'PM'}';
  }

  void sortTimes() {
    times.sort((a, b) {
      final x = parseTime(a);
      final y = parseTime(b);
      return (x.hour * 60 + x.minute).compareTo(y.hour * 60 + y.minute);
    });
  }

  static String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
