import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/icons.dart';
import '../../../../core/theme/colors.dart' as HelodermaColors;
import '../../../../core/theme/styles.dart' as Styles;
import '../../../../core/widgets/my_textfield.dart';
import '../../data/models/treatment.dart';
import '../../logic/treatment_cubit.dart';

class AddTreatmentScreen extends StatefulWidget {
  final Treatment? treatment;
  const AddTreatmentScreen({super.key, this.treatment});

  @override
  State<AddTreatmentScreen> createState() => _AddTreatmentState();
}

class _AddTreatmentState extends State<AddTreatmentScreen> {
  late final TextEditingController _medicationController;
  late final TextEditingController _doseController;
  late final TextEditingController _conditionController;

  late int _periodDays;
  late DateTime _startDate;
  DateTime? _endDate;
  late List<String> _times;
  late bool _remind;

  bool get _editing => widget.treatment != null;

  @override
  void initState() {
    super.initState();
    final t = widget.treatment;
    _medicationController = TextEditingController(
      text: t?.medication ?? 'Metformin',
    );
    _doseController = TextEditingController(text: t?.dose ?? '850');
    _conditionController = TextEditingController(
      text: t?.condition ?? 'Type 2 diabetes',
    );
    _periodDays = t?.periodDays ?? 1;
    _startDate = t?.startDate ?? DateTime(2026, 11, 5);
    _endDate = t?.endDate;
    _times = t != null ? List.of(t.times) : ['8:00 AM', '8:00 PM'];
    _remind = t?.remind ?? true;
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  Future<void> _pickDate({required bool isStart}) async {
    final initialDate = isStart ? _startDate : (_endDate ?? _startDate);
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() {
        if (isStart) {
          _startDate = date;
        } else {
          _endDate = date;
        }
      });
    }
  }

  Future<void> _addTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) {
      final formattedTime = _formatTime(time);
      if (!_times.contains(formattedTime)) {
        setState(() {
          _times.add(formattedTime);
        });
      }
    }
  }

  Future<void> _save() async {
    final medication = _medicationController.text.trim();
    final dose = _doseController.text.trim();

    String? error;
    if (medication.isEmpty) {
      error = 'Please enter the medication name.';
    } else if (double.tryParse(dose) == null) {
      error = 'Please enter the dose as a number (in mg).';
    } else if (_times.isEmpty) {
      error = 'Add at least one time.';
    } else if (_endDate != null && _endDate!.isBefore(_startDate)) {
      error = 'The end date must be after the start date.';
    }

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    final condition = _conditionController.text.trim();
    final t =
        widget.treatment ??
        Treatment(
          medication: medication,
          dose: dose,
          periodDays: _periodDays,
          times: List.of(_times),
          condition: condition,
          startDate: _startDate,
          endDate: _endDate,
          remind: _remind,
        );

    if (widget.treatment != null) {
      t.medication = medication;
      t.dose = dose;
      t.periodDays = _periodDays;
      t.times = List.of(_times);
      t.condition = condition;
      t.startDate = _startDate;
      t.endDate = _endDate;
      t.remind = _remind;
    }

    final result = _editing
        ? await context.read<TreatmentCubit>().updateTreatment(t)
        : await context.read<TreatmentCubit>().addTreatment(t);
    if (!mounted) return;
    if (result.state) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  Widget _timeChip(String label) {
    return Container(
      height: 40,
      padding: const EdgeInsets.only(left: 14, right: 20),
      decoration: BoxDecoration(
        color: HelodermaColors.darkBlue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              setState(() {
                _times.remove(label);
              });
            },
            child: svgIcon('assets/ui/close-white.svg', size: 10),
          ),
        ],
      ),
    );
  }

  Widget _addChip() {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: _addTime,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            svgIcon('assets/ui/plus-gray.svg', size: 10),
            const SizedBox(width: 6),
            Text(
              'Add',
              style: TextStyle(color: HelodermaColors.darkBlue, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration({
    String? hintText,
    String? suffixText,
    Widget? suffixIcon,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey.shade500),
      suffixText: suffixText,
      suffixStyle: TextStyle(color: Colors.grey.shade600),
      suffixIcon: suffixIcon,
      border: border,
      enabledBorder: border,
    );
  }

  Widget _label(String text, {double bottom = 0}) {
    return Padding(
      padding: EdgeInsets.only(left: 8, bottom: bottom),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
      ),
    );
  }

  Widget _doseField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label('Dose'),
        TextFormField(
          controller: _doseController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
          ],
          decoration: _decoration(suffixText: 'mg'),
        ),
      ],
    );
  }

  Widget _frequencyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label('Frequency'),
        DropdownButtonFormField<int>(
          value: _periodDays,
          isExpanded: true,
          decoration: _decoration(),
          items: [
            for (final e in Treatment.periods.entries)
              DropdownMenuItem(
                value: e.key,
                child: Text(e.value, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (v) {
            if (v != null) setState(() => _periodDays = v);
          },
        ),
      ],
    );
  }

  Widget _dateField({
    required String title,
    required DateTime? date,
    required VoidCallback onTap,
    String? hintText,
    VoidCallback? onClear,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(title, bottom: 4),
        TextFormField(
          key: ValueKey(date),
          initialValue: date == null ? '' : Treatment.formatDate(date),
          readOnly: true,
          onTap: onTap,
          decoration: _decoration(
            hintText: hintText,
            suffixIcon: (date != null && onClear != null)
                ? IconButton(
                    icon: Icon(
                      Icons.close,
                      size: 18,
                      color: Colors.grey.shade500,
                    ),
                    onPressed: onClear,
                  )
                : null,
          ),
        ),
      ],
    );
  }

  Widget _reminderRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Remind me at each time',
              style: TextStyle(color: HelodermaColors.darkBlue, fontSize: 14),
            ),
          ),
          Switch(
            value: _remind,
            onChanged: (value) {
              setState(() {
                _remind = value;
              });
            },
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
    _medicationController.dispose();
    _doseController.dispose();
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
                    _editing ? 'Edit treatment' : 'Add treatment',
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
                            title: 'Medication',
                            controller: _medicationController,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _doseField()),
                              const SizedBox(width: 10),
                              Expanded(child: _frequencyField()),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Times', bottom: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  for (final time in _times) _timeChip(time),
                                  _addChip(),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          helodermaTextField(
                            title: 'Condition',
                            controller: _conditionController,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _dateField(
                                  title: 'Start',
                                  date: _startDate,
                                  onTap: () => _pickDate(isStart: true),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _dateField(
                                  title: 'End',
                                  date: _endDate,
                                  hintText: 'Ongoing',
                                  onTap: () => _pickDate(isStart: false),
                                  onClear: () =>
                                      setState(() => _endDate = null),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8, top: 6),
                            child: Text(
                              'Leave the end date empty for a lifetime treatment (no end date).',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _reminderRow(),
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
                  _editing ? 'Save changes' : 'Save treatment',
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
