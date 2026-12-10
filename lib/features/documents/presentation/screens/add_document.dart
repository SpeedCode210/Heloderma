import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/core/constants/icons.dart';
import 'package:heloderma/core/theme/styles.dart' as Styles;
import 'package:heloderma/core/widgets/attachment_field.dart';
import 'package:heloderma/core/widgets/my_datefield.dart';
import 'package:heloderma/core/widgets/my_textfield.dart';

import '../../logic/attachment_form_cubit.dart';
import '../../logic/document_cubit.dart';
import '../../logic/document_form_cubit.dart';

class AddDocumentScreen extends StatelessWidget {
  const AddDocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DocumentFormCubit(context.read<DocumentCubit>()),
      child: const _AddDocumentView(),
    );
  }
}

class _AddDocumentView extends StatelessWidget {
  const _AddDocumentView();

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickDate(BuildContext context) async {
    final cubit = context.read<DocumentFormCubit>();
    final date = await showDatePicker(
      context: context,
      initialDate: cubit.state.date,
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (date != null) cubit.setDate(date);
  }

  Future<void> _pickFile(BuildContext context) async {
    final result = await context.read<DocumentFormCubit>().pickFile();
    if (!result.state && context.mounted) _showError(context, result.message);
  }

  Future<void> _save(BuildContext context) async {
    final result = await context.read<DocumentFormCubit>().submit();
    if (!context.mounted) return;
    if (result.state) {
      Navigator.pop(context);
    } else if (result.message.isNotEmpty) {
      _showError(context, result.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DocumentFormCubit>();

    return Scaffold(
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
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 16),
                  const Text('Add Document', style: Styles.H1),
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
                          helodermaTextField(
                            title: 'Title',
                            controller: cubit.titleController,
                          ),
                          BlocSelector<
                            DocumentFormCubit,
                            AttachmentFormState,
                            DateTime
                          >(
                            selector: (state) => state.date,
                            builder: (context, date) => helodermaDateField(
                              title: 'Date',
                              date: date,
                              onTap: () => _pickDate(context),
                            ),
                          ),
                          helodermaTextField(
                            title: 'Condition',
                            controller: cubit.conditionController,
                          ),
                          helodermaTextField(
                            title: 'Notes',
                            hintText:
                                'Results, advice, changes to treatment...  ',
                            keyboardType: TextInputType.multiline,
                            maxLines: 5,
                            controller: cubit.notesController,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              'Attach a PDF',
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                          BlocBuilder<DocumentFormCubit, AttachmentFormState>(
                            builder: (context, state) => AttachmentField(
                              attachment: state.attachment,
                              busy: state.busy,
                              onPickFile: () => _pickFile(context),
                              onRemove: cubit.removeAttachment,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              BlocSelector<DocumentFormCubit, AttachmentFormState, bool>(
                selector: (state) => state.busy,
                builder: (context, busy) => ElevatedButton(
                  onPressed: busy ? null : () => _save(context),
                  style: Styles.blueButtonStyle,
                  child: busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Save Document',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
