import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'package:heloderma/core/constants/icons.dart';

import 'package:heloderma/features/summary/presentation/screens/summary_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../settings/logic/local_cubit.dart';

import 'package:heloderma/l10n/app_localizations.dart';

class ProfileInfo {
  final String name;
  final int age;
  final String gender;
  final int heightCm;
  final int weightKg;
  final String bloodType;
  final String allergies;
  final String emergencyContact;

  const ProfileInfo({
    required this.name,
    required this.age,
    required this.gender,
    required this.heightCm,
    required this.weightKg,
    required this.bloodType,
    required this.allergies,
    required this.emergencyContact,
  });
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const ProfileInfo _profile = ProfileInfo(
    name: 'Karim',
    age: 34,
    gender: 'Male',
    heightCm: 178,
    weightKg: 76,
    bloodType: 'O+',
    allergies: 'Penicillin',
    emergencyContact: '+213 555 12 34 56',
  );

  Widget _languageSwitcher(BuildContext context) {
    final current = context.watch<LocaleCubit>().state.languageCode;
    const langs = [
      {'code': 'en', 'label': 'EN'},
      {'code': 'fr', 'label': 'FR'},
      {'code': 'ar', 'label': 'ع'},
    ];

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: langs.map((lang) {
          final isSelected = current == lang['code'];
          return GestureDetector(
            onTap: () =>
                context.read<LocaleCubit>().changeLocale(lang['code']!),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? HelodermaColors.darkBlue
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                lang['label']!,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _identity(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: HelodermaColors.bgPink,
          child: Text(
            _profile.name[0].toUpperCase(),
            style: const TextStyle(
              color: HelodermaColors.darkPink,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _profile.name,
                style: Styles.H2.copyWith(color: HelodermaColors.darkBlue),
              ),
              const SizedBox(height: 2),
              Text(
                '${_profile.age} years · ${_profile.gender}',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        _languageSwitcher(context),
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[300]!, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(
            value,
            style: const TextStyle(
              color: HelodermaColors.darkBlue,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoTable(AppLocalizations l10n) {
    final rows = <List<String>>[
      [l10n.height, '${_profile.heightCm} cm'],
      [l10n.weight, '${_profile.weightKg} kg'],
      [l10n.bloodType, _profile.bloodType],
      [l10n.allergies, _profile.allergies],
      [l10n.emergencyContact, _profile.emergencyContact],
    ];
    return Column(
      children: [
        for (final r in rows) _infoRow(r[0], r[1]),
        Divider(height: 1, thickness: 1, color: Colors.grey[300]),
      ],
    );
  }

  Widget _optionTile({
    required String icon,
    required String title,
    required String subtitle,
    required String arrow,
    required VoidCallback onTap,
  }) {
    final radius = BorderRadius.circular(16);
    return Material(
      color: Colors.white,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: HelodermaColors.bgPink,
                  shape: BoxShape.circle,
                ),
                child: svgIcon(icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: HelodermaColors.darkBlue,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ],
                ),
              ),
              svgIcon(arrow, size: 12),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final langCode = context.watch<LocaleCubit>().state.languageCode;
    final arrow = (langCode == 'ar')
        ? 'assets/ui/chevron-left.svg'
        : 'assets/ui/chevron-right.svg';

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _identity(context),
              const SizedBox(height: 24),
              _infoTable(l10n),
              const SizedBox(height: 32),
              Text(
                l10n.options,
                style: Styles.H3.copyWith(
                  color: HelodermaColors.darkBlue,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              _optionTile(
                icon: 'assets/sharing/document.svg',
                title: l10n.summary,
                subtitle: l10n.summarySubtitle,
                arrow: arrow,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      settings: const RouteSettings(
                        name: 'summary',
                      ),
                      builder: (_) => const SummaryScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
