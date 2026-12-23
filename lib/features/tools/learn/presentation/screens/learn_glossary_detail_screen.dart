import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:bloom/features/tools/learn/presentation/providers/learn_providers.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_glossary_utils.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_widgets.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One glossary term: a big letter, the short definition up front, then the
/// longer explanation and related terms.
///
/// Takes the already-loaded [entry], so it opens instantly and offline.
class LearnGlossaryDetailScreen extends StatelessWidget {
  const LearnGlossaryDetailScreen({super.key, required this.entry});

  final LearnEntry entry;

  @override
  Widget build(BuildContext context) {
    final accent = entry.visual.accent.resolve(context);
    final category = entry.category;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(showBack: true, showSkip: false),
      body: SafeArea(
        child: ListView(
          padding:
              phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
          children: [
            Center(
              child: _LetterBadge(
                letter: GlossarySections.letterFor(entry),
                color: accent,
              ),
            ),
            SizedBox(height: AppSpacing.standard),
            Text(
              entry.title,
              textAlign: TextAlign.center,
              style: context.text.headlineSmall,
            ),
            if (category != null) ...[
              SizedBox(height: AppSpacing.tight),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: ShapeDecoration(
                    shape: const StadiumBorder(),
                    color: accent.withValues(alpha: 0.12),
                  ),
                  child: Text(
                    category,
                    style: context.text.labelMedium?.copyWith(color: accent),
                  ),
                ),
              ),
            ],
            SizedBox(height: AppSpacing.group),
            if (entry.summary.isNotEmpty)
              Container(
                padding: EdgeInsets.all(AppSpacing.standard),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.09),
                  borderRadius: AppRadius.cardAll,
                  border: Border.all(color: accent.withValues(alpha: 0.25)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'IN SHORT',
                      style: context.text.labelSmall?.copyWith(
                        color: accent,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: AppSpacing.tight),
                    Text(entry.summary, style: context.text.titleMedium),
                  ],
                ),
              ),
            if (entry.body.isNotEmpty) ...[
              SizedBox(height: AppSpacing.group),
              Text('More detail', style: context.text.titleMedium),
              SizedBox(height: AppSpacing.tight),
              Text(
                entry.body,
                style: context.text.bodyLarge?.copyWith(
                  color: context.colors.textSecondary,
                  height: 1.55,
                ),
              ),
            ],
            if (entry.relatedEntryIds.isNotEmpty) ...[
              SizedBox(height: AppSpacing.group),
              Text('Related terms', style: context.text.titleMedium),
              SizedBox(height: AppSpacing.tight + 4),
              Wrap(
                spacing: AppSpacing.tight,
                runSpacing: AppSpacing.tight,
                children: [
                  for (final id in entry.relatedEntryIds)
                    _RelatedChip(entryId: id, accent: accent),
                ],
              ),
            ],
            SizedBox(height: AppSpacing.section),
            const LearnFootnote(),
          ],
        ),
      ),
    );
  }
}

class _LetterBadge extends StatelessWidget {
  const _LetterBadge({required this.letter, required this.color});

  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(27),
      ),
      child: Center(
        child: Text(
          letter,
          style: context.text.headlineLarge?.copyWith(color: color),
        ),
      ),
    );
  }
}

/// A related term. Resolves the id through the repository and hides itself
/// if the id doesn't match anything, so a stale id in the JSON can't break
/// the page.
class _RelatedChip extends ConsumerWidget {
  const _RelatedChip({required this.entryId, required this.accent});

  final String entryId;
  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final related = ref.watch(learnEntryByIdProvider(entryId)).value;
    if (related == null) return const SizedBox.shrink();

    return ActionChip(
      avatar: PhosphorIcon(
        PhosphorIconsRegular.arrowUpRight,
        size: 16,
        color: accent,
      ),
      label: Text(related.title),
      onPressed: () => openLearnEntry(context, related),
    );
  }
}
