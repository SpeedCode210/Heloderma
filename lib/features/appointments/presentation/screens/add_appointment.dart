import 'package:flutter/material.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/widgets/my_textfield.dart';

import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/features/appointments/data/models/appointment.dart';
import 'package:heloderma/features/appointments/logic/appointment_cubit.dart';
import 'package:heloderma/features/conditions/data/conditions_db.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddAppointmentScreen extends StatefulWidget {
  final Appointment? appointment;
  const AddAppointmentScreen({super.key, this.appointment});

  @override
  State<AddAppointmentScreen> createState() => _AddAppointmentState();
}

class _AddAppointmentState extends State<AddAppointmentScreen> {
  late final TextEditingController _doctorController;
  late final TextEditingController _placeController;
  late final Future<List<Map<String, dynamic>>> _conditionsFuture;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  int? _conditionId;

  late bool _remind24Hours;
  late bool _remind1Hour;

  bool get _editing => widget.appointment != null;

  @override
  void initState() {
    super.initState();
    final a = widget.appointment;
    final now = DateTime.now();
    _doctorController = TextEditingController(text: a?.doctor ?? '');
    _placeController = TextEditingController(text: a?.place ?? '');
    _conditionId = a?.conditionId;
    _conditionsFuture = ConditionDB.instance.getRecords(
      orderBy: 'title COLLATE NOCASE ASC',
    );
    _selectedDate = DateUtils.dateOnly(a?.date ?? now);
    _selectedTime = a?.time ?? TimeOfDay.fromDateTime(now);
    _remind24Hours = a?.remind24Hours ?? true;
    _remind1Hour = a?.remind1Hour ?? true;
  }

  Future<void> _save() async {
    final doctor = _doctorController.text.trim();
    if (doctor.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.plzEnterDoctor)),
      );
      return;
    }

    final existing = widget.appointment;
    final appointment = Appointment(
      id: existing?.id,
      conditionId: _conditionId,
      date: _selectedDate,
      time: _selectedTime,
      doctor: doctor,
      place: _placeController.text.trim(),
      condition: '',
      remind24Hours: _remind24Hours,
      remind1Hour: _remind1Hour,
    );
    final cubit = context.read<AppointmentCubit>();
    final result = existing == null
        ? await cubit.addAppointment(appointment)
        : await cubit.updateAppointment(appointment);

    if (!mounted) return;
    if (result.state) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  Widget _conditionField(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _conditionsFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text(l10n.unableLoadConditions('${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final conditions = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 4),
              child: Text(
                l10n.conditionOptional,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
            ),
            DropdownButtonFormField<int>(
              initialValue: _conditionId,
              decoration: InputDecoration(
                hintText: conditions.isEmpty
                    ? l10n.noConditionFolders
                    : l10n.selectCondition,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              items: [
                for (final condition in conditions)
                  DropdownMenuItem(
                    value: condition['id'] as int,
                    child: Text(condition['title'] as String),
                  ),
              ],
              onChanged: conditions.isEmpty
                  ? null
                  : (value) => setState(() => _conditionId = value),
            ),
          ],
        );
      },
    );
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
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(
            l10n.date,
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
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Text(
            l10n.time,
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
                    _editing ? l10n.editAppointment : l10n.addAppointment,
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
                            title: l10n.doctor,
                            controller: _doctorController,
                          ),
                          const SizedBox(height: 16),

                          helodermaTextField(
                            title: l10n.place,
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

                          _conditionField(context),
                          const SizedBox(height: 8),

                          _reminderRow(
                            label: l10n.remind24h,
                            value: _remind24Hours,
                            onChanged: (value) {
                              setState(() {
                                _remind24Hours = value;
                              });
                            },
                          ),

                          _reminderRow(
                            label: l10n.remind1h,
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
                  _editing ? l10n.saveChanges : l10n.saveAppointment,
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
