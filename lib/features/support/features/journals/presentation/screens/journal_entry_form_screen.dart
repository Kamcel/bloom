import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/controllers/journal_controller.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_type_field.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_form_section.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_privacy_note.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_save_button.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class JournalEntryFormScreen extends ConsumerStatefulWidget {
  const JournalEntryFormScreen({super.key, this.entry});

  final JournalEntry? entry;

  @override
  ConsumerState<JournalEntryFormScreen> createState() =>
      _JournalEntryFormScreenState();
}

class _JournalEntryFormScreenState
    extends ConsumerState<JournalEntryFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late JournalEntryType _entryType;

  bool get _isEditing => widget.entry != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _bodyController = TextEditingController(text: widget.entry?.body ?? '');
    _entryType = widget.entry?.entryType ?? JournalEntryType.privateReflection;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  JournalEntry _buildEntry() {
    final existing = widget.entry;
    final title = _titleController.text.trim();

    return JournalEntry(
      id: existing?.id ?? const Uuid().v4(),
      entryType: _entryType,
      title: title.isEmpty ? null : title,
      body: _bodyController.text.trim(),
      createdAt: existing?.createdAt ?? DateTime.now(),
      updatedAt: existing?.updatedAt,
      linkedEntityType: existing?.linkedEntityType,
      linkedEntityId: existing?.linkedEntityId,
    );
  }

  Future<void> _saveEntry() async {
    if (!_formKey.currentState!.validate()) return;

    final entry = _buildEntry();
    final notifier = ref.read(journalControllerProvider.notifier);

    if (_isEditing) {
      await notifier.updateEntry(entry);
    } else {
      await notifier.createEntry(entry);
    }

    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;

    if (ref.read(journalControllerProvider).hasError) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.journalSaveError)));
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isSaving = ref.watch(journalControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.journalEditEntry : l10n.journalNewEntry),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppInsets.screenHorizontal,
              AppSpacing.standard,
              AppInsets.screenHorizontal,
              AppSpacing.breathing,
            ),
            children: [
              Text(l10n.journalMakeSpace, style: context.text.headlineSmall),
              const SizedBox(height: AppSpacing.tight),
              JournalPrivacyNote(message: l10n.journalPrivateEntry),
              const SizedBox(height: AppSpacing.group),
              JournalFormSection(
                label: l10n.journalEntryType,
                child: JournalEntryTypeField(
                  value: _entryType,
                  onChanged: (type) => setState(() => _entryType = type),
                ),
              ),
              JournalFormSection(
                label: l10n.journalTitleLabel,
                child: TextFormField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(hintText: l10n.journalTitleHint),
                ),
              ),
              JournalFormSection(
                label: l10n.journalThoughts,
                child: TextFormField(
                  controller: _bodyController,
                  minLines: 10,
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.journalThoughtsHint,
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? l10n.journalValidation
                      : null,
                ),
              ),
              const SizedBox(height: AppSpacing.group - AppSpacing.standard),
              JournalSaveButton(
                isEditing: _isEditing,
                isLoading: isSaving,
                onPressed: _saveEntry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
