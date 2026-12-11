import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/services/disease_service.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/l10n/app_localizations.dart';

import '../../data/conditions_db.dart';
import '../../logic/disease_search_cubit.dart';

class NewFolderScreen extends StatefulWidget {
  const NewFolderScreen({super.key});

  @override
  State<NewFolderScreen> createState() => _NewFolderState();
}

class _NewFolderState extends State<NewFolderScreen> {
  late final DiseaseSearchCubit _diseaseSearchCubit;
  late final TextEditingController _conditionNameController;
  late final TextEditingController _followedSinceController;
  late final FocusNode _conditionFocusNode;

  int _selectedIcon = 0;
  bool _saving = false;

  final List<String> _icons = [
    'assets/conditions/bone.svg',
    'assets/conditions/brain.svg',
    'assets/conditions/eye.svg',
    'assets/conditions/tooth.svg',
    'assets/conditions/lungs-wind.svg',
    'assets/conditions/heart-pulse.svg',
  ];

  @override
  void initState() {
    super.initState();
    _diseaseSearchCubit = DiseaseSearchCubit(DiseaseService());
    _conditionNameController = TextEditingController();
    _followedSinceController = TextEditingController(
      text: DateTime.now().year.toString(),
    );
    _conditionFocusNode = FocusNode();
  }

  Future<Iterable<String>> _diseaseOptions(TextEditingValue value, String language) async {
    final query = value.text.trim();
    if (query.isEmpty) {
      _diseaseSearchCubit.clear();
      return const [];
    }

    _diseaseSearchCubit.clear();
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!mounted || query != _conditionNameController.text.trim()) {
      return const [];
    }
    return _diseaseSearchCubit.search(query, language: language);
  }

  Widget _conditionAutocompleteField(AppLocalizations l10n) {
    return BlocBuilder<DiseaseSearchCubit, DiseaseSearchState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                l10n.conditionName,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
            ),
            RawAutocomplete<String>(
              textEditingController: _conditionNameController,
              focusNode: _conditionFocusNode,
              optionsBuilder: (q) => _diseaseOptions(q, Localizations.localeOf(context).languageCode),
              fieldViewBuilder:
                  (context, controller, focusNode, onFieldSubmitted) {
                    return TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      onFieldSubmitted: (_) => onFieldSubmitted(),
                      decoration: InputDecoration(
                        hintText: l10n.egAsthma,
                        suffixIcon: state.isLoading
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    );
                  },
              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 200),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        children: [
                          for (final suggestion in options)
                            ListTile(
                              dense: true,
                              title: Text(suggestion),
                              onTap: () {
                                onSelected(suggestion);
                                _diseaseSearchCubit.clear();
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 6),
                child: Text(
                  l10n.unavSugg(state.error.toString()),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _saveFolder(AppLocalizations l10n) async {
    final name = _conditionNameController.text.trim();
    final yearText = _followedSinceController.text.trim();
    final year = int.tryParse(yearText);

    if (name.isEmpty) {
      _showMessage(l10n.plzEnterCond);
      return;
    }
    if (year == null || year < 1900 || year > DateTime.now().year) {
      _showMessage(l10n.enterValidFollowedSinceYear);
      return;
    }

    setState(() => _saving = true);
    try {
      final existing = await ConditionDB.instance.getRecords(
        where: 'LOWER(title) = ?',
        whereArgs: [name.toLowerCase()],
      );
      if (existing.isNotEmpty) {
        _showMessage(l10n.folderForConditionExists);
        return;
      }

      await ConditionDB.instance.insertRecord({
        'title': name,
        'icon': _icons[_selectedIcon],
        'followed_since': DateTime(year).toIso8601String(),
        'created_at': DateTime.now().toIso8601String(),
      });

      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      _showMessage(l10n.unableSaveFldr(error.toString()));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _diseaseSearchCubit.close();
    _conditionNameController.dispose();
    _followedSinceController.dispose();
    _conditionFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocProvider.value(
      value: _diseaseSearchCubit,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 16),
                    Text(l10n.newFolder, style: Styles.H1),
                  ],
                ),
                Expanded(
                  child: ListView(
                    children: [
                      Form(
                        child: Column(
                          spacing: 16,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _conditionAutocompleteField(l10n),
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                l10n.icon,
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (int i = 0; i < _icons.length; i++)
                                  IconButton(
                                    style: IconButton.styleFrom(
                                      backgroundColor: HelodermaColors.bgPink,
                                      side: BorderSide(
                                        color: _selectedIcon == i
                                            ? HelodermaColors.darkPink
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                    icon: svgIcon(_icons[i], size: 28),
                                    onPressed: () {
                                      setState(() {
                                        _selectedIcon = i;
                                      });
                                    },
                                  ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                l10n.followedSince(''),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                            TextFormField(
                              controller: _followedSinceController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(4),
                              ],
                              decoration: InputDecoration(
                                hintText: l10n.eg(DateTime.now().year),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _saving ? null : () => _saveFolder(l10n),
                  style: Styles.blueButtonStyle,
                  child: Text(
                    _saving ? l10n.savingThreePoints : l10n.saveFolder,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
