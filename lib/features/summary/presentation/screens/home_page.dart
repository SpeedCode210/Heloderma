import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/features/appointments/data/models/appointment.dart';
import 'package:heloderma/features/appointments/logic/appointment_cubit.dart';
import 'package:heloderma/features/profile/logic/profile_cubit.dart';
import 'package:heloderma/features/treatments/data/models/treatment.dart';
import 'package:heloderma/features/treatments/logic/treatment_cubit.dart';
import 'package:heloderma/core/utils/locale_format.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'package:heloderma/core/constants/icons.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _homePageState();
}

class _homePageState extends State<HomePage> {
  late DateTime now;

  @override
  void initState() {
    super.initState();
    now = DateTime.now();
  }

  Widget _reminderWidget({
    required String time,
    required String name,
    required String dose,
    required String taken,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[200]!, width: 2)),
      ),

      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(child: Text(time, style: Styles.H3), width: 75),
          SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Styles.H3),
                Text(dose),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                width: 1,
                color: taken == 'taken'
                    ? HelodermaColors.blue
                    : taken == 'missed'
                    ? HelodermaColors.darkPink
                    : Colors.grey[300]!,
              ),
              color: taken == 'taken'
                  ? HelodermaColors.blue
                  : taken == 'missed'
                  ? HelodermaColors.darkPink
                  : Colors.white,
            ),
            child: SizedBox(width: 24, height: 24),
          ),
        ],
      ),
    );
  }

  Widget _appointmentWidget(BuildContext context, Appointment appointment) {
    final locale = AppLocalizations.of(context)!.localeName;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1, color: Colors.grey[300]!),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(width: 12),
              Column(
                children: [
                  Text(
                    DateFormat('d').format(appointment.date),
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: HelodermaColors.darkBlue,
                    ),
                  ),
                  Text(formatMonth(appointment.date, locale)),
                ],
              ),
              SizedBox(width: 28),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctor +
                          ((appointment.condition == '')
                              ? ''
                              : (' - ${upperCase(appointment.condition)}')),
                      style: Styles.H3,
                    ),
                    Text(
                      formatClock(appointment.date.hour, appointment.date.minute, locale) +
                          ' - ' +
                          appointment.place,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _toMinutes(String time) {
    final parts = time.trim().split(RegExp(r'[:\s]+'));
    int hour = int.parse(parts[0]);
    final int minute = int.parse(parts[1]);
    final String period = parts[2].toUpperCase();

    if (period == 'PM' && hour != 12) hour += 12;
    if (period == 'AM' && hour == 12) hour = 0;

    return hour * 60 + minute;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BlocBuilder<ProfileCubit, Map<String, dynamic>>(
                        builder: (context, state) {
                          if (state['status'] == 'ready') {
                            return Text(
                              l10n.hello(state['name']),
                              style: Styles.H1,
                            );
                          }
                          return Text(
                            l10n.hello("Heloderma"),
                            style: Styles.H1,
                          );
                        },
                      ),
                      Text(formatWeekdayDate(now, l10n.localeName)),
                    ],
                  ),
                ),
                Image(image: AssetImage('assets/heloderma.png'), width: 80),
              ],
            ),
            SizedBox(height: 24),

            BlocBuilder<TreatmentCubit, Map<String, dynamic>>(
              builder: (context, state) {
                if (state['state'] == 'loading') {
                  return Center(child: CircularProgressIndicator());
                }

                int nbTaken = 0;
                int total = 0;
                final treatments = (state['data'] as List).cast<Treatment>();

                List<Map<String, dynamic>> doses = [];

                for (final treatment in treatments) {
                  if (!treatment.isDueOn(DateTime.now())) continue;
                  for (int i = 0; i < treatment.today.length; i++) {
                    Map<String, dynamic> data = {
                      'doseInfo': treatment.today[i],
                    };
                    data['taken'] = treatment.today[i]['status'];
                    if (data['taken'] == 'taken') nbTaken++;
                    data['name'] = upperCase(treatment.medication);
                    data['time'] = treatment.today[i]['time'];
                    data['dose'] = '\u2066${treatment.dose} mg\u2069';
                    doses.add(data);
                    total++;
                  }
                }

                doses.sort(
                  (a, b) =>
                      _toMinutes(a['time']).compareTo(_toMinutes(b['time'])),
                );

                int firstUntaken = 0;
                for (int i = 0; i < doses.length; i++) {
                  if (firstUntaken == i && doses[i]['taken'] != 'pending') {
                    firstUntaken++;
                  }
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (firstUntaken < total)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            width: 1,
                            color: Colors.grey[300]!,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                l10n.nextDose(
                                  Treatment.displayTime(
                                    doses[firstUntaken]['time'],
                                    l10n.localeName,
                                  ),
                                ),
                                textAlign: TextAlign.start,
                                style: TextStyle(color: Colors.grey[600]!),
                              ),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: HelodermaColors.bgPink,
                                      borderRadius: BorderRadius.circular(1000),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: svgIcon(
                                        'assets/treatments/pill-red.svg',
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${doses[firstUntaken]['name']}',
                                        style: Styles.H2,
                                      ),
                                      Text(
                                        '${doses[firstUntaken]["dose"]}',
                                        style: TextStyle(
                                          color: Colors.grey[600]!,
                                        ),
                                        textAlign: TextAlign.start,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              FilledButton(
                                child: Text(l10n.markAsMissed),
                                onPressed: () {
                                  context
                                      .read<TreatmentCubit>()
                                      .changeDoseStatus(
                                        dose: doses[firstUntaken]['doseInfo'],
                                        next: 'missed',
                                      );
                                },
                                style: Styles.blueButtonStyle,
                              ),
                              SizedBox(height: 8),
                              FilledButton(
                                child: Text(l10n.markAsTaken),
                                onPressed: () {
                                  context
                                      .read<TreatmentCubit>()
                                      .changeDoseStatus(
                                        dose: doses[firstUntaken]['doseInfo'],
                                        next: 'taken',
                                      );
                                },
                                style: Styles.blueButtonStyle,
                              ),
                            ],
                          ),
                        ),
                      ),

                    SizedBox(height: 24),
                    Text(
                      l10n.todayProgress(nbTaken, total),
                      style: Styles.H2,
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: 8),
                    for (final dose in doses)
                      _reminderWidget(
                        time: Treatment.displayTime(
                          dose['time'],
                          l10n.localeName,
                        ),
                        name: dose['name'],
                        dose: dose['dose'],
                        taken: dose['taken'],
                      ),
                  ],
                );
              },
            ),
            SizedBox(height: 12),
            Text(
              l10n.appointments,
              style: Styles.H2,
              textAlign: TextAlign.start,
            ),
            BlocBuilder<AppointmentCubit, Map<String, dynamic>>(
              builder: (context, state) {
                if (state['state'] == 'loading') {
                  return const Center(child: CircularProgressIndicator());
                }
                final appointments = (state['data'] as List)
                    .cast<Appointment>();
                final upcoming = appointments.toList()
                  ..sort((a, b) {
                    final byDate = a.date.compareTo(b.date);
                    if (byDate != 0) return byDate;
                    return (a.time.hour * 60 + a.time.minute).compareTo(
                      b.time.hour * 60 + b.time.minute,
                    );
                  });

                return upcoming.isEmpty
                    ? Text(
                        l10n.noUpcomingAppointment,
                        style: TextStyle(color: Colors.grey[600]),
                      )
                    : Column(
                        children: [
                          for (int i = 0; i < upcoming.length; i++)
                            _appointmentWidget(context, upcoming[i]),
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
