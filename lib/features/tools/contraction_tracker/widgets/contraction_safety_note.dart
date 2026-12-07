import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

// SAFETY WORDING: have a qualified midwife review before release.
const String _headline = 'A timing tool, not a diagnosis';
const String _pattern =
    'Contraction patterns alone can’t tell you whether labour has started. '
    'Follow your maternity team’s advice about when to contact them.';
const String _urgent =
    'Please don’t wait for a particular pattern if you have vaginal bleeding, '
    'your baby is moving less than usual, you have severe or constant pain, '
    'or anything else is worrying you. Contact your maternity team straight away.';

/// The safety message. Full on the home and summary screens. Compact on the
/// timer, where tapping it opens the full text.
class ContractionSafetyNote extends StatelessWidget {
  const ContractionSafetyNote({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      color: context.colors.primarySoft.withValues(alpha: 0.3),
      borderRadius: AppRadius.cardAll,
    );

    if (compact) {
      return Material(
        color: Colors.transparent,
        borderRadius: AppRadius.cardAll,
        child: InkWell(
          borderRadius: AppRadius.cardAll,
          onTap: () => _showFull(context),
          child: Ink(
            padding: const EdgeInsets.all(AppSpacing.standard),
            decoration: decoration,
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, size: 20, color: context.colors.primary),
                const SizedBox(width: AppSpacing.tight),
                Expanded(
                  child: Text(
                    'This is a timing tool, not a diagnosis. Contact your maternity team straight away if you’re worried. Tap to read more.',
                    style: context.text.bodySmall?.copyWith(height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 20, color: context.colors.primary),
              const SizedBox(width: AppSpacing.tight),
              Text(_headline, style: context.text.titleMedium),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(_pattern, style: context.text.bodySmall?.copyWith(height: 1.5)),
          const SizedBox(height: AppSpacing.tight),
          Text(_urgent, style: context.text.bodySmall?.copyWith(height: 1.5)),
        ],
      ),
    );
  }

  void _showFull(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(_headline),
        content: const Text('$_pattern\n\n$_urgent'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}
