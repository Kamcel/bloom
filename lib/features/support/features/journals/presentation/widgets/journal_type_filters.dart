import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/utils/journal_entry_presentation.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class JournalTypeFilters extends StatelessWidget {
  const JournalTypeFilters({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final JournalEntryType? selectedType;
  final ValueChanged<JournalEntryType?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _FilterChip(
            label: l10n.journalFilterAll,
            selected: selectedType == null,
            onTap: () => onChanged(null),
          ),
          for (final type in JournalEntryType.values)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.tight),
              child: _FilterChip(
                label: type.localizedLabel(context),
                selected: selectedType == type,
                onTap: () => onChanged(type),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      labelStyle: context.text.labelMedium?.copyWith(
        color: selected
            ? context.colors.onPrimary
            : context.colors.textSecondary,
      ),
      backgroundColor: context.colors.card,
      selectedColor: context.colors.primary,
      side: BorderSide.none,
      shape: const StadiumBorder(),
    );
  }
}
