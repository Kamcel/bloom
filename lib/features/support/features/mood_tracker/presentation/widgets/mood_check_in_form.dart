import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_note_field.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_picker_grid.dart';
import 'package:flutter/material.dart';

/// The check-in state: pick one mood, optionally add a note, save.
class MoodCheckInForm extends StatelessWidget {
  const MoodCheckInForm({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.noteController,
    required this.isUpdating,
    required this.isSaving,
    required this.onSave,
    required this.onOpenHistory,
  });

  final MoodType? selected;
  final ValueChanged<MoodType> onSelected;
  final TextEditingController noteController;

  /// True when today already has a check-in, so saving updates it.
  final bool isUpdating;
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.standard,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Text('How are you feeling today?', style: context.text.headlineMedium),
        const SizedBox(height: AppSpacing.tight),
        Text(
          isUpdating
              ? 'You’ve already checked in today. You can change it if how you feel has shifted.'
              : 'Pick the one that fits best right now. There are no wrong answers.',
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        MoodPickerGrid(selected: selected, onSelected: onSelected),
        const SizedBox(height: AppSpacing.group),
        MoodNoteField(controller: noteController),
        const SizedBox(height: AppSpacing.group),
        FilledButton(
          onPressed: selected == null || isSaving ? null : onSave,
          child: isSaving
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(isUpdating ? 'Update check-in' : 'Save check-in'),
        ),
        Center(
          child: TextButton(
            onPressed: onOpenHistory,
            child: const Text('View mood history'),
          ),
        ),
      ],
    );
  }
}
