import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_guide_step.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_tool_registry.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_widgets.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One tool guide, in the order the brief asks for: what it does, when to
/// use it, how to use it, understanding the results, important notes, then a
/// button straight into the tool.
///
/// Takes the already-loaded [entry], so it opens instantly and offline with
/// no loading state of its own.
class LearnGuideDetailScreen extends StatelessWidget {
  const LearnGuideDetailScreen({super.key, required this.entry});

  final LearnEntry entry;

  @override
  Widget build(BuildContext context) {
    final accent = entry.visual.accent.resolve(context);
    final toolBuilder = entry.relatedToolId == null
        ? null
        : learnToolRoutes[entry.relatedToolId];

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(showBack: true, showSkip: false),
      body: ListView(
        padding: phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
        children: [
          LearnPageHeader(
            icon: entry.visual.icon,
            color: accent,
            title: entry.title,
            subtitle: entry.summary,
          ),
          SizedBox(height: AppSpacing.group),
          if (entry.body.isNotEmpty) ...[
            _SectionCard(
              icon: PhosphorIconsRegular.lightbulb,
              title: 'What it does',
              accent: accent,
              child: _Paragraph(entry.body),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          if (entry.whenToUse != null) ...[
            _SectionCard(
              icon: PhosphorIconsRegular.clockCountdown,
              title: 'When to use it',
              accent: accent,
              child: _Paragraph(entry.whenToUse!),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          if (entry.steps.isNotEmpty) ...[
            _SectionCard(
              icon: PhosphorIconsRegular.listNumbers,
              title: 'How to use it',
              accent: accent,
              child: _StepTimeline(steps: entry.steps, accent: accent),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          if (entry.understandingResults != null) ...[
            _SectionCard(
              icon: PhosphorIconsRegular.chartBar,
              title: 'Understanding the results',
              accent: accent,
              child: _Paragraph(entry.understandingResults!),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          if (entry.importantNote != null) ...[
            LearnCallout(
              icon: PhosphorIconsRegular.info,
              title: 'Important to know',
              body: entry.importantNote!,
              color: LearnAccent.rose.resolve(context),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          SizedBox(height: AppSpacing.tight),
          const LearnFootnote(),
        ],
      ),
      bottomNavigationBar: toolBuilder == null
          ? null
          : SafeArea(
              child: Padding(
                padding:
                    phrScreenInsets +
                    EdgeInsets.symmetric(vertical: AppSpacing.standard),
                child: SizedBox(
                  height: kPhrButtonHeight,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: toolBuilder)),
                    icon: const PhosphorIcon(PhosphorIconsRegular.arrowUpRight),
                    label: Text(
                      'Open ${entry.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.accent,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              LearnIconTile(icon: icon, color: accent, size: 36),
              SizedBox(width: AppSpacing.tight + 4),
              Expanded(child: Text(title, style: context.text.titleMedium)),
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          child,
        ],
      ),
    );
  }
}

class _Paragraph extends StatelessWidget {
  const _Paragraph(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.text.bodyMedium?.copyWith(
        color: context.colors.textSecondary,
        height: 1.5,
      ),
    );
  }
}

/// Numbered steps joined by a soft line, so the order reads at a glance.
class _StepTimeline extends StatelessWidget {
  const _StepTimeline({required this.steps, required this.accent});

  final List<LearnGuideStep> steps;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 32,
                  child: Column(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: accent.withValues(alpha: 0.14),
                        ),
                        child: Center(
                          child: Text(
                            '${i + 1}',
                            style: context.text.labelLarge?.copyWith(
                              color: accent,
                            ),
                          ),
                        ),
                      ),
                      if (i < steps.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: accent.withValues(alpha: 0.2),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.standard),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      bottom: i < steps.length - 1 ? AppSpacing.standard : 0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(steps[i].title, style: context.text.titleSmall),
                        const SizedBox(height: 2),
                        Text(
                          steps[i].description,
                          style: context.text.bodyMedium?.copyWith(
                            color: context.colors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
