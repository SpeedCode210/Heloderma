import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/widgets/my_textfield.dart';

import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/features/appointments/data/models/appointment.dart';

class AddAppointmentScreen extends StatefulWidget {
  final Appointment? appointment;
  const AddAppointmentScreen({super.key, this.appointment});

  @override
  State<AddAppointmentScreen> createState() => _AddAppointmentState();
}

class _AddAppointmentState extends State<AddAppointmentScreen> {
  late final TextEditingController _doctorController;
  late final TextEditingController _placeController;
  late final TextEditingController _conditionController;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;

  late bool _remind24Hours;
  late bool _remind1Hour;

  bool get _editing => widget.appointment != null;

  @override
  void initState() {
    super.initState();
    final a = widget.appointment;
    _doctorController = TextEditingController(text: a?.doctor ?? 'Dr Benali');
    _placeController = TextEditingController(
      text: a?.place ?? 'El Azhar Clinic, Algiers',
    );
    _conditionController = TextEditingController(
      text: a?.condition ?? 'Hypertension',
    );
    _selectedDate = a?.date ?? DateTime(2026, 11, 12);
    _selectedTime = a?.time ?? const TimeOfDay(hour: 10, minute: 30);
    _remind24Hours = a?.remind24Hours ?? true;
    _remind1Hour = a?.remind1Hour ?? true;
  }

  void _save() {
    final a = widget.appointment;
    if (a == null) {
      Navigator.pop(
        context,
        Appointment(
          date: _selectedDate,
          time: _selectedTime,
          doctor: _doctorController.text.trim(),
          place: _placeController.text.trim(),
          condition: _conditionController.text.trim(),
          remind24Hours: _remind24Hours,
          remind1Hour: _remind1Hour,
        ),
      );
    } else {
      a.date = _selectedDate;
      a.time = _selectedTime;
      a.doctor = _doctorController.text.trim();
      a.place = _placeController.text.trim();
      a.condition = _conditionController.text.trim();
      a.remind24Hours = _remind24Hours;
      a.remind1Hour = _remind1Hour;
      Navigator.pop(context, a);
    }
  }

  String _formatDate(DateTime date) {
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

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '$hour:$minute $period';
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (time != null) {
      setState(() {
        _selectedTime = time;
      });
    }
  }

  Widget _dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(
            'Date',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ),
        TextFormField(
          key: ValueKey(_selectedDate),
          initialValue: _formatDate(_selectedDate),
          readOnly: true,
          onTap: _pickDate,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }

  Widget _timeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(
            'Time',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ),
        TextFormField(
          key: ValueKey(_selectedTime),
          initialValue: _formatTime(_selectedTime),
          readOnly: true,
          onTap: _pickTime,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }

  Widget _reminderRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: HelodermaColors.darkBlue, fontSize: 14),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            thumbColor: const WidgetStatePropertyAll(Colors.white),
            trackColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? HelodermaColors.blue
                  : Colors.grey.shade300,
            ),
            trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _doctorController.dispose();
    _placeController.dispose();
    _conditionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    _editing ? 'Edit appointment' : 'Add appointment',
                    style: Styles.H1,
                  ),
                ],
              ),

              Expanded(
                child: ListView(
                  children: [
                    Form(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          helodermaTextField(
                            title: 'Doctor',
                            controller: _doctorController,
                          ),
                          const SizedBox(height: 16),

                          helodermaTextField(
                            title: 'Place',
                            controller: _placeController,
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(child: _dateField()),
                              const SizedBox(width: 10),
                              Expanded(child: _timeField()),
                            ],
                          ),
                          const SizedBox(height: 16),

                          helodermaTextField(
                            title: 'Condition',
                            controller: _conditionController,
                          ),
                          const SizedBox(height: 8),

                          _reminderRow(
                            label: 'Remind me 24 hours before',
                            value: _remind24Hours,
                            onChanged: (value) {
                              setState(() {
                                _remind24Hours = value;
                              });
                            },
                          ),

                          _reminderRow(
                            label: 'Remind me 1 hour before',
                            value: _remind1Hour,
                            onChanged: (value) {
                              setState(() {
                                _remind1Hour = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              ElevatedButton(
                onPressed: _save,
                style: Styles.blueButtonStyle,
                child: Text(
                  _editing ? 'Save changes' : 'Save appointment',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
