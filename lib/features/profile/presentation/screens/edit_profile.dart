import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/widgets/my_textfield.dart';
import 'package:heloderma/features/profile/logic/profile_cubit.dart';
import 'package:heloderma/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:heloderma/core/utils/locale_format.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class EditProfileScreen extends StatefulWidget {
  final Map<String, dynamic>? profile;

  const EditProfileScreen({super.key, this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _weightController;
  late final TextEditingController _heightController;
  late final TextEditingController _allergiesController;
  late final TextEditingController _emergencyContactController;

  DateTime? _birthDate;
  String? _sex;
  String? _bloodType;
  String? _avatarPath;
  bool _saving = false;
  bool _pickingAvatar = false;

  bool get _editing => widget.profile != null;

  static const _sexes = ['Female', 'Male'];
  static const _bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    _nameController = TextEditingController(
      text: profile?['name'] as String? ?? '',
    );
    _weightController = TextEditingController(
      text: (profile?['weight_kg'] as num?)?.toString() ?? '',
    );
    _heightController = TextEditingController(
      text: (profile?['height_cm'] as num?)?.toString() ?? '',
    );
    _allergiesController = TextEditingController(
      text: profile?['allergies'] as String? ?? '',
    );
    _emergencyContactController = TextEditingController(
      text: profile?['emergency_contact'] as String? ?? '',
    );

    final birthDate = profile?['birth_date'] as String?;
    if (birthDate != null && birthDate.isNotEmpty) {
      _birthDate = DateTime.tryParse(birthDate);
    }
    _sex = profile?['sex'] as String?;
    if (_sex != null && !_sexes.contains(_sex)) _sex = null;
    _bloodType = profile?['blood_type'] as String?;
    if (_bloodType != null && !_bloodTypes.contains(_bloodType)) {
      _bloodType = null;
    }
    _avatarPath = profile?['avatar_path'] as String?;
  }

  InputDecoration _decoration({String? hintText, Widget? suffixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey.shade500),
      suffixIcon: suffixIcon,
      border: border,
      enabledBorder: border,
    );
  }

  Widget _label(String text, {double bottom = 4}) {
    return Padding(
      padding: EdgeInsets.only(left: 8, bottom: bottom),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
      ),
    );
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 30),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (date != null) setState(() => _birthDate = date);
  }

  Future<void> _pickAvatar() async {
    setState(() => _pickingAvatar = true);
    try {
      final result = await FilePicker.pickFiles(type: FileType.image);
      final picked = result.firstOrNull;
      final sourcePath = picked?.path;
      if (sourcePath == null) return;

      final base = await getApplicationDocumentsDirectory();
      final directory = Directory(p.join(base.path, 'profile'));
      if (!await directory.exists()) await directory.create(recursive: true);

      var extension = p.extension(sourcePath).toLowerCase();
      if (!['.jpg', '.jpeg', '.png', '.webp'].contains(extension)) {
        extension = '.jpg';
      }
      final fileName =
          'avatar_${DateTime.now().millisecondsSinceEpoch}$extension';
      await File(sourcePath).copy(p.join(directory.path, fileName));

      if (mounted) setState(() => _avatarPath = 'profile/$fileName');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.unableChoosePhoto('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _pickingAvatar = false);
    }
  }

  double? _parsePositiveNumber(String value) {
    final number = double.tryParse(value.trim());
    if (number == null || number <= 0) return null;
    return number;
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    final weightText = _weightController.text.trim();
    final heightText = _heightController.text.trim();
    final weight = weightText.isEmpty ? null : _parsePositiveNumber(weightText);
    final height = heightText.isEmpty ? null : _parsePositiveNumber(heightText);

    final l10n = AppLocalizations.of(context)!;
    String? error;
    if (name.isEmpty) {
      error = l10n.plzEnterName;
    } else if (weightText.isNotEmpty && weight == null) {
      error = l10n.plzEnterValidWeight;
    } else if (heightText.isNotEmpty && height == null) {
      error = l10n.plzEnterValidHeight;
    }

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    setState(() => _saving = true);
    try {
      await context.read<ProfileCubit>().setProfile({
        'name': name,
        'birth_date': _birthDate?.toIso8601String(),
        'sex': _sex,
        'blood_type': _bloodType,
        'weight_kg': weight,
        'height_cm': height,
        'allergies': _allergiesController.text.trim().isEmpty
            ? null
            : _allergiesController.text.trim(),
        'emergency_contact': _emergencyContactController.text.trim().isEmpty
            ? null
            : _emergencyContactController.text.trim(),
        'avatar_path': _avatarPath,
      });
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.unableSaveProfile('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _avatarField() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(l10n.profilePhoto),
        Row(
          children: [
            ProfileAvatar(avatarPath: _avatarPath, name: _nameController.text),
            const SizedBox(width: 12),
            TextButton.icon(
              onPressed: _pickingAvatar ? null : _pickAvatar,
              icon: _pickingAvatar
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.photo_library_outlined, size: 18),
              label: Text(
                _avatarPath == null ? l10n.choosePhoto : l10n.changePhoto,
              ),
            ),
            if (_avatarPath != null)
              IconButton(
                onPressed: () => setState(() => _avatarPath = null),
                icon: Icon(Icons.close, color: Colors.grey.shade600, size: 18),
              ),
          ],
        ),
      ],
    );
  }

  Widget _birthDateField() {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(l10n.birthDate),
        TextFormField(
          key: ValueKey(_birthDate),
          initialValue: _birthDate == null
              ? ''
              : formatDate(_birthDate!, l10n.localeName),
          readOnly: true,
          onTap: _pickBirthDate,
          decoration: _decoration(
            hintText: l10n.selectBirthDate,
            suffixIcon: _birthDate == null
                ? null
                : IconButton(
                    icon: Icon(
                      Icons.close,
                      size: 18,
                      color: Colors.grey.shade500,
                    ),
                    onPressed: () => setState(() => _birthDate = null),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _dropdownField({
    required String title,
    required String hint,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
    String Function(String option)? labelOf,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _label(title),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: _decoration(),
          hint: Text(hint),
          items: [
            for (final option in options)
              DropdownMenuItem(
                value: option,
                child: Text(labelOf?.call(option) ?? option),
              ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _allergiesController.dispose();
    _emergencyContactController.dispose();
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
                    icon: svgIcon(backChevron(context), size: 16),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    _editing ? l10n.editProfile : l10n.createProfile,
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
                          _avatarField(),
                          const SizedBox(height: 16),
                          helodermaTextField(
                            title: l10n.nameLabel,
                            hintText: l10n.eg('Karim Benali'),
                            controller: _nameController,
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _birthDateField()),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _dropdownField(
                                  title: l10n.sexLabel,
                                  hint: l10n.selectSex,
                                  value: _sex,
                                  options: _sexes,
                                  labelOf: (v) =>
                                      v == 'Male' ? l10n.sexMale : l10n.sexFemale,
                                  onChanged: (value) =>
                                      setState(() => _sex = value),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: helodermaTextField(
                                  title: l10n.weightKg,
                                  hintText: l10n.eg('76'),
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  controller: _weightController,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: helodermaTextField(
                                  title: l10n.heightCm,
                                  hintText: l10n.eg('178'),
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  controller: _heightController,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _dropdownField(
                            title: l10n.bloodType,
                            hint: l10n.bloodType,
                            value: _bloodType,
                            options: _bloodTypes,
                            onChanged: (value) =>
                                setState(() => _bloodType = value),
                          ),
                          const SizedBox(height: 16),
                          helodermaTextField(
                            title: l10n.allergies,
                            hintText: l10n.allergiesHint,
                            keyboardType: TextInputType.multiline,
                            maxLines: 3,
                            controller: _allergiesController,
                          ),
                          const SizedBox(height: 16),
                          helodermaTextField(
                            title: l10n.emergencyContact,
                            keyboardType: TextInputType.phone,
                            controller: _emergencyContactController,
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                style: Styles.blueButtonStyle,
                child: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _editing ? l10n.saveChanges : l10n.createProfile,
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
