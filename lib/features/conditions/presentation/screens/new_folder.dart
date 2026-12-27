import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/icons.dart';
import '../../../../core/theme/colors.dart' as HelodermaColors;
import '../../../../core/theme/styles.dart' as Styles;
import '../../../../l10n/app_localizations.dart';
import '../../data/models/conditions_models.dart';
import '../../logic/conditions_cubit.dart';

class NewFolderScreen extends StatelessWidget {
  const NewFolderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocConsumer<ConditionsCubit, ConditionsState>(
            listenWhen: (_, state) => state.saved || state.formError != null,
            listener: _onResult,
            builder: _buildForm,
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, ConditionsState state) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<ConditionsCubit>();

    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: 16,
          children: [
            IconButton(
              icon: svgIcon('assets/ui/chevron-left.svg', size: 16),
              onPressed: () => Navigator.pop(context),
            ),
            Text(l10n.newFolder, style: Styles.H1),
          ],
        ),
        Expanded(
          child: ListView(
            children: [
              _label(l10n.conditionName),
              _nameField(context, state),
              const SizedBox(height: 16),
              _label(l10n.icon),
              _iconPicker(context, state.selectedIcon),
              const SizedBox(height: 16),
              _label(l10n.followedSince('')),
              TextFormField(
                initialValue: cubit.year,
                onChanged: (value) => cubit.year = value,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                decoration: _decoration(l10n.eg(DateTime.now().year)),
              ),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: state.saving ? null : cubit.save,
          style: Styles.blueButtonStyle,
          child: Text(
            state.saving ? l10n.savingThreePoints : l10n.saveFolder,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        text,
        style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
      ),
    );
  }

  InputDecoration _decoration(String hint, {Widget? suffix}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );
    return InputDecoration(
      hintText: hint,
      suffixIcon: suffix,
      border: border,
      enabledBorder: border,
    );
  }

  Widget _nameField(BuildContext context, ConditionsState state) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<ConditionsCubit>();
    final language = Localizations.localeOf(context).languageCode;

    const spinner = Padding(
      padding: EdgeInsets.all(12),
      child: SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RawAutocomplete<String>(
          optionsBuilder: (value) => cubit.search(value.text, language),
          onSelected: cubit.selectSuggestion,
          fieldViewBuilder: (_, controller, focusNode, onSubmit) {
            return TextFormField(
              controller: controller,
              focusNode: focusNode,
              onFieldSubmitted: (_) => onSubmit(),
              decoration: _decoration(
                l10n.egAsthma,
                suffix: state.searching ? spinner : null,
              ),
            );
          },
          optionsViewBuilder: (_, onSelected, options) {
            return _suggestions(options, onSelected);
          },
        ),
        if (state.searchError.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 6),
            child: Text(
              l10n.unavSugg(state.searchError),
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }

  Widget _suggestions(
    Iterable<String> options,
    void Function(String) onSelected,
  ) {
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
              for (final option in options)
                ListTile(
                  dense: true,
                  title: Text(option),
                  onTap: () => onSelected(option),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconPicker(BuildContext context, int selected) {
    final icons = ConditionsCubit.icons;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < icons.length; i++)
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: HelodermaColors.bgPink,
              side: BorderSide(
                width: 2,
                color: i == selected
                    ? HelodermaColors.darkPink
                    : Colors.transparent,
              ),
            ),
            icon: svgIcon(icons[i], size: 28),
            onPressed: () => context.read<ConditionsCubit>().selectIcon(i),
          ),
      ],
    );
  }

  void _onResult(BuildContext context, ConditionsState state) {
    if (state.saved) {
      Navigator.of(context).pop();
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final message = switch (state.formError!) {
      NewFolderError.emptyName => l10n.plzEnterCond,
      NewFolderError.invalidYear => l10n.enterValidFollowedSinceYear,
      NewFolderError.duplicate => l10n.folderForConditionExists,
      NewFolderError.saveFailed => l10n.unableSaveFldr('${state.errorDetails}'),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}