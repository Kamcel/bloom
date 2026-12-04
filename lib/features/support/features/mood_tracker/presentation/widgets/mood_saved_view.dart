import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_face_badge.dart';
import 'package:flutter/material.dart';

/// The saved state. Worried, anxious or sad also get a gentle offer of
/// support, which can always be dismissed.
class MoodSavedView extends StatelessWidget {
  const MoodSavedView({
    super.key,
    required this.kind,
    required this.showSupportOffer,
    required this.onExploreSupport,
    required this.onMaybeLater,
    required this.onBackToSupport,
    required this.onViewHistory,
  });

  final MoodKind kind;
  final bool showSupportOffer;
  final VoidCallback? onExploreSupport;
  final VoidCallback onMaybeLater;
  final VoidCallback onBackToSupport;
  final VoidCallback onViewHistory;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Center(child: MoodFaceBadge(kind: kind, size: 96)),
        const SizedBox(height: AppSpacing.group),
        Text(
          'Saved. Thank you for checking in.',
          textAlign: TextAlign.center,
          style: context.text.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          'Noticing how you feel is a kind thing to do for yourself.',
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        if (showSupportOffer && onExploreSupport != null) ...[
          const SizedBox(height: AppSpacing.group),
          _SupportOffer(
            onExplore: onExploreSupport!,
            onMaybeLater: onMaybeLater,
          ),
        ],
        const SizedBox(height: AppSpacing.group),
        OutlinedButton(
          onPressed: onBackToSupport,
          child: const Text('Back to Support'),
        ),
        Center(
          child: TextButton(
            onPressed: onViewHistory,
            child: const Text('See my mood history'),
          ),
        ),
      ],
    );
  }
}

class _SupportOffer extends StatelessWidget {
  const _SupportOffer({required this.onExplore, required this.onMaybeLater});

  final VoidCallback onExplore;
  final VoidCallback onMaybeLater;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Would you like to talk through what’s on your mind?',
            style: context.text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              FilledButton(
                onPressed: onExplore,
                child: const Text('Explore support'),
              ),
              const SizedBox(width: AppSpacing.tight),
              TextButton(
                onPressed: onMaybeLater,
                child: const Text('Maybe later'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
