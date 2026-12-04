import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/utils/journal_entry_presentation.dart';
import 'package:bloom/features/support/features/journals/utils/journal_formatters.dart';
import 'package:flutter/material.dart';

class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({super.key, required this.entry, required this.onTap});

  final JournalEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        // IntrinsicHeight lets the card grow with its text instead of
        // clipping it, while the stripe keeps its 142 minimum.
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TypeStripe(type: entry.entryType),
              Expanded(child: _CardContent(entry: entry)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeStripe extends StatelessWidget {
  const _TypeStripe({required this.type});

  final JournalEntryType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      constraints: const BoxConstraints(minHeight: 142),
      color: type.color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(type.icon, color: Colors.white.withValues(alpha: 0.9), size: 25),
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
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.entry});

  final JournalEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.standard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  entry.displayTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.tight),
              Text(
                formatEntryDay(entry.createdAt),
                style: context.text.labelSmall,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            entry.entryType.label,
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
    );
  }
}
