import 'package:flutter/material.dart';

class Appointment {
  int? id;
  int? conditionId;
  DateTime date;
  TimeOfDay time;
  String doctor;
  String place;
  String condition;
  bool remind24Hours;
  bool remind1Hour;

  Appointment({
    this.id,
    this.conditionId,
    required this.date,
    required this.time,
    required this.doctor,
    required this.place,
    required this.condition,
    this.remind24Hours = true,
    this.remind1Hour = true,
  });

  factory Appointment.fromMap(Map<String, dynamic> map) {
    final scheduledAt = DateTime.parse(map['scheduled_at'] as String);
    return Appointment(
      id: map['id'] as int,
      conditionId: map['condition_id'] as int?,
      date: DateTime(scheduledAt.year, scheduledAt.month, scheduledAt.day),
      time: TimeOfDay(hour: scheduledAt.hour, minute: scheduledAt.minute),
      doctor: map['doctor_name'] as String? ?? '',
      place: map['location'] as String? ?? '',
      condition: map['condition_title'] as String? ?? '',
      remind24Hours: map['remind_24h'] == 1,
      remind1Hour: map['remind_1h'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    final scheduledAt = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    final doctorName = doctor.trim();
    final location = place.trim();
    return {
      'condition_id': conditionId,
      'title': doctorName.isEmpty ? 'Appointment' : doctorName,
      'doctor_name': doctorName.isEmpty ? null : doctorName,
      'location': location.isEmpty ? null : location,
      'scheduled_at': scheduledAt.toIso8601String(),
      'remind_24h': remind24Hours ? 1 : 0,
      'remind_1h': remind1Hour ? 1 : 0,
    };
  }

  String get timeLabel {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }
}
