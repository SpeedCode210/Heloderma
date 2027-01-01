import 'package:flutter/material.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/features/appointments/data/models/appointment.dart';
import 'package:heloderma/features/appointments/logic/appointment_cubit.dart';
import 'package:heloderma/features/appointments/presentation/screens/add_appointment.dart';

import 'package:heloderma/core/constants/icons.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  static const _months = [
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

  Future<void> _addAppointment(BuildContext context) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'appointment_form'),
        builder: (_) => const AddAppointmentScreen(),
      ),
    );
  }

  Future<void> _editAppointment(BuildContext context, Appointment appointment) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        settings: const RouteSettings(name: 'appointment_form'),
        builder: (_) => AddAppointmentScreen(appointment: appointment),
      ),
    );
  }

  Future<void> _deleteAppointment(
    BuildContext context,
    Appointment appointment,
  ) async {
    final month = _months[appointment.date.month - 1].substring(0, 3);
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteAppointmentConfirm),
        content: Text(
          '${appointment.doctor} · $month ${appointment.date.day} · '
          '${appointment.timeLabel}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              'Delete',
              style: TextStyle(color: HelodermaColors.darkPink),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    if (appointment.id == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.appointmentNotSaved)));
      return;
    }

    final result = await context.read<AppointmentCubit>().deleteAppointment(
      appointment.id!,
    );
    if (!result.state && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  Widget _dayCell(
    BuildContext context,
    int day,
    DateTime month,
    DateTime selected,
    List<Appointment> appointments,
  ) {
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    if (day < 1 || day > daysInMonth) {
      return const SizedBox(height: 44);
    }

    final date = DateTime(month.year, month.month, day);
    Color? background;
    if (DateUtils.isSameDay(date, DateTime.now())) {
      background = HelodermaColors.darkBlue;
    }
    if (appointments.any((a) => DateUtils.isSameDay(a.date, date))) {
      background = HelodermaColors.darkPink;
    }

    return GestureDetector(
      onTap: () => context.read<AppointmentCubit>().selectDay(date),
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          border: DateUtils.isSameDay(date, selected)
              ? Border.all(color: HelodermaColors.darkBlue, width: 2)
              : null,
        ),
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 16,
            color: background == null ? HelodermaColors.darkBlue : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _weekdays() {
    const weekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
    return Row(
      children: [
        for (final day in weekdays)
          Expanded(
            child: Center(
              child: Text(day, style: TextStyle(color: Colors.grey[600])),
            ),
          ),
      ],
    );
  }

  Widget _calendarGrid(
    BuildContext context,
    DateTime month,
    DateTime selected,
    List<Appointment> appointments,
  ) {
    final emptyCells = DateTime(month.year, month.month, 1).weekday % 7;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final rows = ((emptyCells + daysInMonth) / 7).ceil();

    return Column(
      children: [
        for (int week = 0; week < rows; week++)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                for (int column = 0; column < 7; column++)
                  Expanded(
                    child: Center(
                      child: _dayCell(
                        context,
                        week * 7 + column - emptyCells + 1,
                        month,
                        selected,
                        appointments,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _appointmentRow(
    BuildContext context,
    Appointment appointment,
    bool filled,
  ) {
    final month = _months[appointment.date.month - 1].substring(0, 3);
    final details = [
      appointment.doctor,
      appointment.condition,
    ].where((value) => value.isNotEmpty).join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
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
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$month ${appointment.date.day} · ${appointment.timeLabel}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: HelodermaColors.darkBlue,
                  ),
                ),
                if (details.isNotEmpty)
                  Text(
                    details,
                    style: TextStyle(color: HelodermaColors.darkBlue),
                  ),
                if (appointment.place.isNotEmpty)
                  Text(
                    appointment.place,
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
                  _editAppointment(context, appointment);
                } else {
                  _deleteAppointment(context, appointment);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    Map<String, dynamic> state,
  ) {
    final month = state['month'] as DateTime;
    final selected = state['selected'] as DateTime;
    final appointments = (state['data'] as List).cast<Appointment>();
    final today = DateUtils.dateOnly(DateTime.now());
    final upcoming =
        appointments
            .where((appointment) => !appointment.date.isBefore(today))
            .toList()
          ..sort((a, b) {
            final byDate = a.date.compareTo(b.date);
            if (byDate != 0) return byDate;
            return (a.time.hour * 60 + a.time.minute).compareTo(
              b.time.hour * 60 + b.time.minute,
            );
          });

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.calendar, style: Styles.H1),
          Row(
            children: [
              Text(
                '${_months[month.month - 1]} ${month.year}',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const Spacer(),
              IconButton(
                icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                onPressed: () =>
                    context.read<AppointmentCubit>().changeMonth(-1),
              ),
              IconButton(
                icon: svgIcon('assets/ui/chevron-right.svg', size: 12),
                onPressed: () =>
                    context.read<AppointmentCubit>().changeMonth(1),
              ),
            ],
          ),
          _weekdays(),
          _calendarGrid(context, month, selected, appointments),
          const SizedBox(height: 24),
          Text(
            l10n.upcoming,
            style: Styles.H3.copyWith(color: HelodermaColors.darkBlue),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: upcoming.isEmpty
                ? Text(
                    l10n.noUpcomingAppointment,
                    style: TextStyle(color: Colors.grey[600]),
                  )
                : ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      for (int i = 0; i < upcoming.length; i++)
                        _appointmentRow(context, upcoming[i], i == 0),
                    ],
                  ),
          ),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => _addAppointment(context),
              icon: svgIcon('assets/ui/plus-white.svg', size: 11),
              label: const Text('Add appointment'),
              style: Styles.blueButtonStyle,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _buildScaffold(context, l10n);
  }

  Widget _buildScaffold(BuildContext context, AppLocalizations l10n) {
    return BlocBuilder<AppointmentCubit, Map<String, dynamic>>(
      builder: (context, state) {
        if (state['state'] == 'loading') {
          return const Center(child: CircularProgressIndicator());
        }
        if (state['state'] == 'error') {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state['message'] as String),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.read<AppointmentCubit>().load(),
                  child: Text(l10n.retry),
                ),
              ],
            ),
          );
        }
        return _buildContent(context, l10n, state);
      },
    );
  }
}
