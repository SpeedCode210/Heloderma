import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/services/disease_service.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/widgets/my_textfield.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;

import 'package:heloderma/core/constants/icons.dart';

import '../../logic/disease_search_cubit.dart';

class NewFolderScreen extends StatefulWidget {
  const NewFolderScreen({super.key});

  @override
  State<NewFolderScreen> createState() => _NewFolderState();
}

class _NewFolderState extends State<NewFolderScreen> {
  late final DiseaseSearchCubit _diseaseSearchCubit;
  late final TextEditingController _conditionNameController;
  late final FocusNode _conditionFocusNode;

  int _selectedIcon = 0;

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
    _conditionFocusNode = FocusNode();
  }

  Future<Iterable<String>> _diseaseOptions(TextEditingValue value) async {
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
    return _diseaseSearchCubit.search(query);
  }

  Widget _conditionAutocompleteField() {
    return BlocBuilder<DiseaseSearchCubit, DiseaseSearchState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                'Condition name',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
            ),
            RawAutocomplete<String>(
              textEditingController: _conditionNameController,
              focusNode: _conditionFocusNode,
              optionsBuilder: _diseaseOptions,
              fieldViewBuilder:
                  (context, controller, focusNode, onFieldSubmitted) {
                    return TextFormField(
                      controller: controller,
                      focusNode: focusNode,
                      onFieldSubmitted: (_) => onFieldSubmitted(),
                      decoration: InputDecoration(
                        hintText: 'e.g. Asthma',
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
                  'Suggestions unavailable: ${state.error}',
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

  @override
  void dispose() {
    _diseaseSearchCubit.close();
    _conditionNameController.dispose();
    _conditionFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _diseaseSearchCubit,
      child: Scaffold(
        body: Padding(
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
                  Text('New Folder', style: Styles.H1),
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
                          _conditionAutocompleteField(),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              'Icon',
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
                          helodermaTextField(
                            title: 'Followed since',
                            hintText: '2026',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: Styles.blueButtonStyle,
                child: const Text(
                  'Save Document',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
