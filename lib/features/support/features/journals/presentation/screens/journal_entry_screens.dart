
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/controllers/journal_controller.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class JournalEntryDetailScreen extends StatelessWidget {
  const JournalEntryDetailScreen({
    super.key,
    required this.entry,
  });

  final JournalEntry entry;

  @override
  Widget build(BuildContext context) {
    final title = entry.title?.trim().isNotEmpty == true
        ? entry.title!
        : journalEntryTypeLabel(entry.entryType);

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Journal'),
        actions: [
          IconButton(
            tooltip: 'Edit entry',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => JournalEntryFormScreen(entry: entry),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.group,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            Text(title, style: context.text.headlineMedium),
            const SizedBox(height: AppSpacing.tight),
            Text(
              DateFormat('EEEE, MMMM d, yyyy • hh:mm a')
                  .format(entry.createdAt),
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.group),
            Text(
              entry.body,
              style: context.text.bodyLarge?.copyWith(height: 1.8),
            ),
            const SizedBox(height: AppSpacing.breathing),
            Row(
              children: [
                Icon(
                  Icons.lock_outline_rounded,
                  size: 16,
                  color: context.colors.textSecondary,
                ),
                const SizedBox(width: AppSpacing.tight),
                Text(
                  'Only you can see this entry.',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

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

    _titleController = TextEditingController(
      text: widget.entry?.title ?? '',
    );

    _bodyController = TextEditingController(
      text: widget.entry?.body ?? '',
    );

    _entryType = widget.entry?.entryType ??
        JournalEntryType.privateReflection;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _saveEntry() async {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final existing = widget.entry;

    final entry = JournalEntry(
      id: existing?.id ?? const Uuid().v4(),
      entryType: _entryType,
      title: _titleController.text.trim().isEmpty
          ? null
          : _titleController.text.trim(),
      body: _bodyController.text.trim(),
      createdAt: existing?.createdAt ?? now,
      updatedAt: existing?.updatedAt,
      linkedEntityType: existing?.linkedEntityType,
      linkedEntityId: existing?.linkedEntityId,
    );

    final notifier = ref.read(journalControllerProvider.notifier);

    if (_isEditing) {
      await notifier.updateEntry(entry);
    } else {
      await notifier.createEntry(entry);
    }

    if (!mounted) return;

    final result = ref.read(journalControllerProvider);

    if (result.hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your entry could not be saved. Please try again.'),
        ),
      );
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final saveState = ref.watch(journalControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit entry' : 'New entry'),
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
              Text(
                'Make space for your thoughts.',
                style: context.text.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.tight),
              Text(
                'This entry is private and belongs to you.',
                style: context.text.bodySmall,
              ),
              const SizedBox(height: AppSpacing.group),
              Text(
                'Entry type',
                style: context.text.titleSmall,
              ),
              const SizedBox(height: AppSpacing.tight),
              DropdownButtonFormField<JournalEntryType>(
                initialValue: _entryType,
                decoration: const InputDecoration(),
                items: JournalEntryType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(journalEntryTypeLabel(type)),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _entryType = value);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.standard),
              Text(
                'Title',
                style: context.text.titleSmall,
              ),
              const SizedBox(height: AppSpacing.tight),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Give your entry a title (optional)',
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              Text(
                'Your thoughts',
                style: context.text.titleSmall,
              ),
              const SizedBox(height: AppSpacing.tight),
              TextFormField(
                controller: _bodyController,
                minLines: 10,
                maxLines: null,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Start writing...',
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Write something before saving.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.group),
              FilledButton(
                onPressed: saveState.isLoading ? null : _saveEntry,
                child: saveState.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Text(_isEditing ? 'Save changes' : 'Save entry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
