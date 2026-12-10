import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heloderma/features/appointments/data/models/appointment.dart';

void main() {
  test('appointment keeps its condition and schedule in the database map', () {
    final appointment = Appointment(
      conditionId: 7,
      date: DateTime(2026, 12, 10),
      time: const TimeOfDay(hour: 14, minute: 30),
      doctor: 'Dr Example',
      place: 'Clinic',
      condition: 'Asthma',
      remind24Hours: false,
      remind1Hour: true,
    );

    final stored = appointment.toMap();
    final restored = Appointment.fromMap({
      ...stored,
      'id': 12,
      'condition_title': 'Asthma',
    });

    expect(stored['condition_id'], 7);
    expect(restored.id, 12);
    expect(restored.condition, 'Asthma');
    expect(restored.date, DateTime(2026, 12, 10));
    expect(restored.time, const TimeOfDay(hour: 14, minute: 30));
    expect(restored.remind24Hours, isFalse);
    expect(restored.remind1Hour, isTrue);
  });
}
