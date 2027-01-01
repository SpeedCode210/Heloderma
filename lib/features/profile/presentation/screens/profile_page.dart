import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/features/profile/logic/profile_cubit.dart';
import 'package:heloderma/features/profile/presentation/screens/edit_profile.dart';
import 'package:heloderma/features/profile/presentation/widgets/profile_avatar.dart';

import 'package:heloderma/features/summary/presentation/screens/summary_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../settings/logic/local_cubit.dart';

import 'package:heloderma/l10n/app_localizations.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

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

  int? _age(String? birthDateValue) {
    if (birthDateValue == null || birthDateValue.isEmpty) return null;
    final birthDate = DateTime.tryParse(birthDateValue);
    if (birthDate == null) return null;

    final now = DateTime.now();
    var age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age < 0 ? null : age;
  }

  Widget _identity(BuildContext context, Map<String, dynamic> profile) {
    final l10n = AppLocalizations.of(context)!;
    final name = profile['name'] as String? ?? '';
    final sex = profile['sex'] as String?;
    final age = _age(profile['birth_date'] as String?);
    final details = [
      if (age != null) l10n.yearsOld(age),
      if (sex == 'Male') l10n.sexMale,
      if (sex == 'Female') l10n.sexFemale,
    ];

    return Row(
      children: [
        ProfileAvatar(
          avatarPath: profile['avatar_path'] as String?,
          name: name,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Styles.H2.copyWith(color: HelodermaColors.darkBlue),
              ),
              const SizedBox(height: 2),
              Text(
                details.isEmpty ? AppLocalizations.of(context)!.personalInfo : details.join(' · '),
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
          Expanded(
            child: Text(label, style: TextStyle(color: Colors.grey[600])),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: HelodermaColors.darkBlue,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _textValue(dynamic value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? '—' : text;
  }

  String _measurementValue(dynamic value, String unit) {
    if (value is! num) return '—';
    final formatted = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
    return '\u2066$formatted $unit\u2069';
  }

  Widget _infoTable(AppLocalizations l10n, Map<String, dynamic> profile) {
    final rows = <List<String>>[
      [l10n.height, _measurementValue(profile['height_cm'], 'cm')],
      [l10n.weight, _measurementValue(profile['weight_kg'], 'kg')],
      [l10n.bloodType, _textValue(profile['blood_type'])],
      [l10n.allergies, _textValue(profile['allergies'])],
      [l10n.emergencyContact, _textValue(profile['emergency_contact'])],
    ];
    return Column(
      children: [
        for (final r in rows) _infoRow(r[0], r[1]),
        Divider(height: 1, thickness: 1, color: Colors.grey[300]),
      ],
    );
  }

  Widget _optionTile({
    required BuildContext context,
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
                child: svgIcon(icon, color: HelodermaColors.darkPink),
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
              Padding(
                padding: EdgeInsets.only(
                  left: Directionality.of(context) == TextDirection.rtl ? 12 : 0,
                ),
                child: svgIcon(arrow, size: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openProfileEditor(
    BuildContext context, {
    Map<String, dynamic>? profile,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        settings: RouteSettings(
          name: profile == null ? 'create-profile' : 'edit-profile',
        ),
        builder: (_) => EditProfileScreen(profile: profile),
      ),
    );
  }

  Widget _emptyProfile(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context)!.createYourProfile,
              textAlign: TextAlign.center,
              style: Styles.H2.copyWith(color: HelodermaColors.darkBlue),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.personalizeProfileSub,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _openProfileEditor(context),
              style: Styles.blueButtonStyle,
              child: Text(
                AppLocalizations.of(context)!.createProfile,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileError(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context)!.unableLoadProfile,
              textAlign: TextAlign.center,
              style: Styles.H2.copyWith(color: HelodermaColors.darkBlue),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.tryAgain,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.read<ProfileCubit>().load(),
              style: Styles.blueButtonStyle,
              child: Text(AppLocalizations.of(context)!.retry, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final arrow = forwardChevron(context);

    return BlocBuilder<ProfileCubit, Map<String, dynamic>>(
      builder: (context, state) {
        if (state['status'] == 'loading') {
          return const Center(child: CircularProgressIndicator());
        }
        if (state['status'] == 'uninitialized') {
          return _emptyProfile(context);
        }
        if (state['status'] == 'error') {
          return _profileError(context);
        }
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _identity(context, state),
                const SizedBox(height: 24),
                _infoTable(l10n, state),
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
                  context: context,
                  icon: 'assets/navigation/nav-profile.svg',
                  title: l10n.editProfile,
                  subtitle: l10n.updatePersonalInfo,
                  arrow: arrow,
                  onTap: () => _openProfileEditor(context, profile: state),
                ),
                const SizedBox(height: 12),
                _optionTile(
                  context: context,
                  icon: 'assets/sharing/document.svg',
                  title: l10n.summary,
                  subtitle: l10n.summarySubtitle,
                  arrow: arrow,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        settings: const RouteSettings(name: 'summary'),
                        builder: (_) => const SummaryScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
