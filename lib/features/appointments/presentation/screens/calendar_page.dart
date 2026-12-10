import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/features/appointments/data/models/appointment.dart';
import 'package:heloderma/features/appointments/presentation/screens/add_appointment.dart';

import 'package:heloderma/core/constants/icons.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected = DateTime.now();
  final List<Appointment> _appointments = [
    Appointment(
      date: DateTime(2026, 11, 24),
      time: const TimeOfDay(hour: 9, minute: 0),
      doctor: 'Dr Meziane',
      place: 'Private practice, Sétif',
      condition: 'Endocrinology',
    ),
    Appointment(
      date: DateTime(2026, 12, 12),
      time: const TimeOfDay(hour: 10, minute: 30),
      doctor: 'Dr Benali',
      place: 'El Azhar Clinic, Algiers',
      condition: 'Cardiology',
    ),
  ];

  int get _daysInMonth => DateTime(_month.year, _month.month + 1, 0).day;
  int get _emptyCells => DateTime(_month.year, _month.month, 1).weekday % 7;

  List<Appointment> get _upcoming {
    final today = DateUtils.dateOnly(DateTime.now());
    final list = _appointments.where((a) => !a.date.isBefore(today)).toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  bool _hasAppointment(DateTime d) =>
      _appointments.any((a) => DateUtils.isSameDay(a.date, d));

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
    });
  }

  void _selectDay(DateTime date) {
    setState(() {
      _selected = date;
    });
  }

  Future<void> _addAppointment() async {
    final created = await Navigator.of(context).push<Appointment>(
      MaterialPageRoute(
        settings: const RouteSettings(
          name: 'appointment_form',
        ),
        builder: (_) => const AddAppointmentScreen(),
      ),
    );
    if (created != null) {
      setState(() => _appointments.add(created));
    }
  }

  Future<void> _editAppointment(Appointment a) async {
    // The appointment is updated in place by the edit screen.
    await Navigator.of(context).push(
      MaterialPageRoute(
        settings: const RouteSettings(
          name: 'appointment_form',
        ),
        builder: (_) => AddAppointmentScreen(appointment: a),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> _deleteAppointment(Appointment a) async {
    final month = _months[a.date.month - 1].substring(0, 3);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete appointment?'),
        content: Text('${a.doctor} · $month ${a.date.day} · ${a.timeLabel}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              'Delete',
              style: TextStyle(color: HelodermaColors.darkPink),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() => _appointments.remove(a));
    }
  }

  Widget _dayCell(int day) {
    if (day < 1 || day > _daysInMonth) return SizedBox(height: 44);
    final date = DateTime(_month.year, _month.month, day);

    Color? bg;
    if (DateUtils.isSameDay(date, DateTime.now())) {
      bg = HelodermaColors.darkBlue;
    }
    if (_hasAppointment(date)) bg = HelodermaColors.darkPink;

    return GestureDetector(
      onTap: () => _selectDay(date),
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          border: DateUtils.isSameDay(date, _selected)
              ? Border.all(color: HelodermaColors.darkBlue, width: 2)
              : null,
        ),
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 16,
            color: bg == null ? HelodermaColors.darkBlue : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _weekdays() {
    final letters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      children: [
        for (final l in letters)
          Expanded(
            child: Center(
              child: Text(l, style: TextStyle(color: Colors.grey[600])),
            ),
          ),
      ],
    );
  }

  Widget _grid() {
    final rows = ((_emptyCells + _daysInMonth) / 7).ceil();
    return Column(
      children: [
        for (int week = 0; week < rows; week++)
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Row(
              children: [
                for (int col = 0; col < 7; col++)
                  Expanded(
                    child: Center(
                      child: _dayCell(week * 7 + col - _emptyCells + 1),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _appointmentRow(Appointment a, bool filled) {
    final month = _months[a.date.month - 1].substring(0, 3);
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: filled ? HelodermaColors.darkPink : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey[300]!),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$month ${a.date.day} · ${a.timeLabel}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: HelodermaColors.darkBlue,
                  ),
                ),
                Text(
                  '${a.doctor} · ${a.condition}',
                  style: TextStyle(color: HelodermaColors.darkBlue),
                ),
                Text(
                  a.place,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 32,
            height: 24,
            child: PopupMenuButton<String>(
              padding: EdgeInsets.zero,
              icon: Icon(Icons.more_vert, size: 20, color: Colors.grey[600]),
              onSelected: (value) {
                if (value == 'edit') {
                  _editAppointment(a);
                } else {
                  _deleteAppointment(a);
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(
                    'Delete',
                    style: TextStyle(color: HelodermaColors.darkPink),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final upcoming = _upcoming;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Calendar', style: Styles.H1),
            Row(
              children: [
                Text(
                  '${_months[_month.month - 1]} ${_month.year}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                Spacer(),
                IconButton(
                  icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                  onPressed: () => _changeMonth(-1),
                ),
                IconButton(
                  icon: svgIcon('assets/ui/chevron-right.svg', size: 12),
                  onPressed: () => _changeMonth(1),
                ),
              ],
            ),
            _weekdays(),
            _grid(),
            SizedBox(height: 24),
            Text(
              'Upcoming',
              style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
            ),
            SizedBox(height: 12),
            Expanded(
              child: upcoming.isEmpty
                  ? Text(
                      'No upcoming appointments',
                      style: TextStyle(color: Colors.grey[600]),
                    )
                  : ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        for (int i = 0; i < upcoming.length; i++)
                          _appointmentRow(upcoming[i], i == 0),
                      ],
                    ),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _addAppointment,
                icon: svgIcon('assets/ui/plus-white.svg', size: 11),
                label: Text('Add appointment'),
                style: Styles.blueButtonStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
