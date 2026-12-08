import 'package:flutter/material.dart';

class Appointment {
  DateTime date;
  TimeOfDay time;
  String doctor;
  String place;
  String condition;
  bool remind24Hours;
  bool remind1Hour;

  Appointment({
    required this.date,
    required this.time,
    required this.doctor,
    required this.place,
    required this.condition,
    this.remind24Hours = true,
    this.remind1Hour = true,
  });

  String get timeLabel {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }
}
