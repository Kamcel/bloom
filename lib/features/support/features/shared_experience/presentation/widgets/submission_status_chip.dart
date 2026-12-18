import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_presentation.dart';
import 'package:flutter/material.dart';

class SubmissionStatusChip extends StatelessWidget {
  const SubmissionStatusChip({super.key, required this.status});

  final ExperienceModerationStatus status;

  @override
  Widget build(BuildContext context) {
    final color = status.color(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(status.localizedLabel(context), style: context.text.labelSmall),
        ],
      ),
    );
  }
}
