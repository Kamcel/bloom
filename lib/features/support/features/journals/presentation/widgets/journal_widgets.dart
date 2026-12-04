
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class JournalHeader extends StatelessWidget {
  const JournalHeader({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text('The Journal', style: context.text.headlineMedium),
        ),
        IconButton.filled(
          onPressed: onAdd,
          style: IconButton.styleFrom(
            backgroundColor: context.colors.success,
            foregroundColor: context.colors.textPrimary,
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
    );
  }
}

class JournalSearchField extends StatelessWidget {
  const JournalSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: 'Search an entry',
        prefixIcon: Icon(Icons.search_rounded),
        suffixIcon: Icon(Icons.tune_rounded),
      ),
    );
  }
}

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
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _FilterChip(
            label: 'All',
            selected: selectedType == null,
            onTap: () => onChanged(null),
          ),
          const SizedBox(width: AppSpacing.tight),
          ...JournalEntryType.values.map(
            (type) => Padding(
              padding: const EdgeInsets.only(right: AppSpacing.tight),
              child: _FilterChip(
                label: journalEntryTypeLabel(type),
                selected: selectedType == type,
                onTap: () => onChanged(type),
              ),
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

class JournalSectionHeading extends StatelessWidget {
  const JournalSectionHeading({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: context.text.titleLarge),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({
    super.key,
    required this.entry,
    required this.onTap,
  });

  final JournalEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = journalEntryColor(entry.entryType);
    final title = entry.title?.trim().isNotEmpty == true
        ? entry.title!
        : journalEntryTypeLabel(entry.entryType);

    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 64,
              height: 142,
              color: color,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    journalEntryIcon(entry.entryType),
                    color: Colors.white.withValues(alpha: 0.9),
                    size: 25,
                  ),
                  const SizedBox(height: AppSpacing.standard),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.standard),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.titleMedium,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.tight),
                        Text(
                          DateFormat('MMM d').format(entry.createdAt),
                          style: context.text.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.tight),
                    Text(
                      journalEntryTypeLabel(entry.entryType),
                      style: context.text.labelSmall?.copyWith(
                        color: context.colors.secondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.tight),
                    Text(
                      entry.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.tight),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: context.colors.icon,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JournalEmptyView extends StatelessWidget {
  const JournalEmptyView({
    super.key,
    required this.hasSearch,
    required this.onCreate,
  });

  final bool hasSearch;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.breathing,
        horizontal: AppSpacing.group,
      ),
      child: Column(
        children: [
          Icon(
            Icons.auto_stories_outlined,
            size: 48,
            color: context.colors.secondary,
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            hasSearch ? 'No matching entries' : 'Your journal starts here',
            style: context.text.titleLarge,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            hasSearch
                ? 'Try another search or change your filter.'
                : 'A quiet place for your thoughts, questions and reflections.',
            textAlign: TextAlign.center,
            style: context.text.bodySmall,
          ),
          if (!hasSearch) ...[
            const SizedBox(height: AppSpacing.standard),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Write your first entry'),
            ),
          ],
        ],
      ),
    );
  }
}

String journalEntryTypeLabel(JournalEntryType type) {
  return switch (type) {
    JournalEntryType.privateQuestion => 'Private question',
    JournalEntryType.assessmentHistory => 'Assessment',
    JournalEntryType.moodNote => 'Mood note',
    JournalEntryType.privateReflection => 'Personal reflection',
    JournalEntryType.savedSupportInfo => 'Saved support',
  };
}

IconData journalEntryIcon(JournalEntryType type) {
  return switch (type) {
    JournalEntryType.privateQuestion => Icons.question_answer_outlined,
    JournalEntryType.assessmentHistory => Icons.assignment_outlined,
    JournalEntryType.moodNote => Icons.spa_outlined,
    JournalEntryType.privateReflection => Icons.eco_outlined,
    JournalEntryType.savedSupportInfo => Icons.bookmark_outline_rounded,
  };
}

Color journalEntryColor(JournalEntryType type) {
  return switch (type) {
    JournalEntryType.privateQuestion => AppColor.deepLavender,
    JournalEntryType.assessmentHistory => AppColor.mutedRose,
    JournalEntryType.moodNote => AppColor.softSage,
    JournalEntryType.privateReflection => AppColor.primaryDeep,
    JournalEntryType.savedSupportInfo => AppColor.deepPlum,
  };
}
