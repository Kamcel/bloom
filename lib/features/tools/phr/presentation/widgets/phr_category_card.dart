import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_dashed_button.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One of the four cards on "My Medical Records".
///
/// Empty group: dashed "Upload a photo or PDF".
/// Group with records: "(01)" count, "+" button, dashed "View all".
class PhrCategoryCard extends StatelessWidget {
  const PhrCategoryCard({
    super.key,
    required this.group,
    required this.count,
    required this.onUpload,
    required this.onViewAll,
  });

  final PhrRecordGroup group;
  final int count;
  final VoidCallback onUpload;
  final VoidCallback onViewAll;

  bool get _hasRecords => count > 0;

  @override
  Widget build(BuildContext context) {
    final accent = group.accent(context);

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: group.tint(context),
        borderRadius: BorderRadius.circular(AppRadius.feature),
        border: Border.all(color: group.outline(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: context.colors.card,
                  borderRadius: AppRadius.cardAll,
                ),
                child: Center(
                  child: PhosphorIcon(group.icon, color: accent, size: 28),
                ),
              ),
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: group.title,
                        children: [
                          if (_hasRecords)
                            TextSpan(
                              text: '  (${count.toString().padLeft(2, '0')})',
                              style: TextStyle(
                                color: context.colors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                      style: context.text.titleLarge,
                    ),
                    SizedBox(height: AppSpacing.tight),
                    Text(
                      group.subtitle,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (_hasRecords) ...[
                SizedBox(width: AppSpacing.tight),
                PhrAddButton(
                  color: accent,
                  size: 48,
                  rounded: true,
                  onTap: onUpload,
                ),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          PhrDashedButton(
            label: _hasRecords ? 'View all' : 'Upload a photo or PDF',
            color: accent,
            onTap: _hasRecords ? onViewAll : onUpload,
          ),
        ],
      ),
    );
  }
}
