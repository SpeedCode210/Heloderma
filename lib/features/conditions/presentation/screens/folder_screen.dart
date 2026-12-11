import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/features/documents/presentation/screens/add_document.dart';
import 'package:heloderma/features/documents/presentation/widgets/documents_list.dart';
import 'package:heloderma/features/visits/presentation/screens/add_visit.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:intl/intl.dart';
import 'package:heloderma/features/treatments/presentation/screens/add_treatment.dart';
import 'package:heloderma/features/treatments/data/models/treatment.dart';
import 'package:heloderma/features/treatments/logic/treatment_cubit.dart';
import 'package:heloderma/features/treatments/presentation/widgets/status_circle.dart';
import 'package:heloderma/features/visits/logic/visit_cubit.dart';

import 'package:heloderma/core/constants/icons.dart';

class FolderScreen extends StatefulWidget {
  final int conditionId;
  final String conditionName;
  final String? conditionIcon;

  const FolderScreen({
    super.key,
    required this.conditionId,
    required this.conditionName,
    this.conditionIcon,
  });

  @override
  State<FolderScreen> createState() => _FolderScreenState();
}

class _FolderScreenState extends State<FolderScreen> {
  int _selectedTab = 0;

  final List<String> _labels = ['Visit', 'Document', 'Treatment'];

  final List<String> _daysWeek = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  String _todayStatus(Treatment treatment) {
    final statuses = treatment.today
        .map((dose) => dose['status'] as String? ?? 'pending')
        .toList();
    if (statuses.isNotEmpty && statuses.every((status) => status == 'taken')) {
      return 'taken';
    }
    if (statuses.contains('missed')) return 'missed';
    return 'pending';
  }

  Widget _treatmentWidget(Treatment treatment) {
    final today = DateUtils.dateOnly(DateTime.now());
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!, width: 2)),
      ),
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: HelodermaColors.bgBlue,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: svgIcon('assets/treatments/pill-blue.svg'),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(treatment.medication, style: Styles.H2),
                Text(
                  treatment.details,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (int i = 0; i < 7; i++)
                      statusCircle(
                        _daysWeek[DateUtils.addDaysToDate(
                              today,
                              i - 6,
                            ).weekday %
                            7],
                        i < 6 ? treatment.history[i] : _todayStatus(treatment),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _visitWidget(Map<String, dynamic> visit) {
    final date = DateTime.parse(visit['visited_at'] as String);
    final doctor = visit['clinic_or_doctor'] as String? ?? '';
    final specialty = visit['specialty'] as String? ?? '';
    final summary = visit['summary'] as String? ?? '';
    final subtitle = [
      doctor,
      specialty,
    ].where((value) => value.isNotEmpty).join(' - ');

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(width: 2, color: Colors.grey[200]!)),
      ),
      padding: EdgeInsetsGeometry.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: HelodermaColors.bgBlue,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(12),
            child: Icon(
              Icons.medical_services_outlined,
              color: HelodermaColors.blue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(DateFormat('MMM dd, yyyy').format(date), style: Styles.H3),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(color: HelodermaColors.darkBlue),
                  ),
                if (summary.isNotEmpty) Text(summary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getMainView(BuildContext context) {
    if (_selectedTab == 0) {
      return BlocBuilder<VisitCubit, Map<String, dynamic>>(
        builder: (context, state) {
          final status = state['state'] as String;
          if (status == 'loading') {
            return const Center(child: CircularProgressIndicator());
          }
          if (status == 'error') {
            return Center(child: Text(state['message'] as String));
          }
          final visits = (state['data'] as List)
              .cast<Map<String, dynamic>>()
              .where((visit) => visit['condition_id'] == widget.conditionId)
              .toList();
          if (visits.isEmpty) {
            return const Center(child: Text('No visits yet'));
          }
          return ListView.builder(
            itemCount: visits.length,
            itemBuilder: (context, i) => _visitWidget(visits[i]),
          );
        },
      );
    }
    if (_selectedTab == 1) {
      return DocumentsList(conditionId: widget.conditionId);
    }
    if (_selectedTab == 2) {
      return BlocBuilder<TreatmentCubit, Map<String, dynamic>>(
        builder: (context, state) {
          final status = state['state'] as String;
          if (status == 'loading') {
            return const Center(child: CircularProgressIndicator());
          }
          if (status == 'error') {
            return Center(child: Text(state['message'] as String));
          }
          final treatments = (state['data'] as List)
              .cast<Treatment>()
              .where((treatment) => treatment.conditionId == widget.conditionId)
              .toList();
          if (treatments.isEmpty) {
            return const Center(child: Text('No treatments yet'));
          }
          return ListView.builder(
            itemCount: treatments.length,
            itemBuilder: (context, i) => _treatmentWidget(treatments[i]),
          );
        },
      );
    }

    return Center(child: Text('Please select a tab'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  SizedBox(width: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: HelodermaColors.bgPink,
                      borderRadius: BorderRadius.circular(1000),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: svgIcon(
                        widget.conditionIcon == null ||
                                widget.conditionIcon!.isEmpty
                            ? 'assets/conditions/heart.svg'
                            : widget.conditionIcon!,
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(widget.conditionName, style: Styles.H1),
                ],
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey[100]!,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < _labels.length; i++)
                      i == _selectedTab
                          ? Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedTab = i;
                                  });
                                },
                                style: Styles.whiteButtonStyle,
                                child: Text(
                                  '${_labels[i]}s',
                                  style: TextStyle(
                                    color: HelodermaColors.darkBlue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                          : Expanded(
                              child: TextButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedTab = i;
                                  });
                                },
                                style: Styles.transparentButtonStyle,
                                child: Text(
                                  '${_labels[i]}s',
                                  style: TextStyle(color: Colors.grey[800]!),
                                ),
                              ),
                            ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Expanded(child: _getMainView(context)),
              ElevatedButton(
                style: Styles.blueButtonStyle,
                onPressed: () {
                  if (_selectedTab == 0) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: 'visit_form'),
                        builder: (_) =>
                            AddVisitScreen(conditionName: widget.conditionName),
                      ),
                    );
                  }
                  if (_selectedTab == 1) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: 'document_form'),
                        builder: (_) => AddDocumentScreen(
                          conditionName: widget.conditionName,
                        ),
                      ),
                    );
                  }
                  if (_selectedTab == 2) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: 'treatment_form'),
                        builder: (_) => AddTreatmentScreen(
                          conditionName: widget.conditionName,
                        ),
                      ),
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    svgIcon('assets/ui/plus-white.svg', size: 11),
                    Text(
                      ' Add ${_labels[_selectedTab]}',
                      style: TextStyle(color: Colors.white),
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
}
