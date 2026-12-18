import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/profile/presentation/providers/profile_pregnancy_provider.dart';
import 'package:bloom/features/profile/presentation/utils/profile_l10n.dart';
import 'package:bloom/features/profile/presentation/widgets/pregnancy_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PregnancyOverviewCard extends ConsumerWidget {
  const PregnancyOverviewCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pregnancy = ref.watch(profilePregnancyProvider);
    final l10n = context.profileL10n;

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.feature),
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: pregnancy.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Text(
          l10n.profilePregnancyUnavailable,
          style: context.text.bodyMedium,
        ),
        data: (record) {
          if (record == null || record.effectiveDueDate == null) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.profileMyPregnancy, style: context.text.titleMedium),
                SizedBox(height: AppSpacing.tight),
                Text(
                  l10n.profilePregnancyNotAdded,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            );
          }

          final dueDate = record.effectiveDueDate!;
          final today = DateTime.now();
          final todayOnly = DateTime.utc(today.year, today.month, today.day);

          final daysPregnant = 280 - dueDate.difference(todayOnly).inDays;

          final weeks = daysPregnant ~/ 7;
          final days = daysPregnant % 7;

          final datingSource = _datingSource(record, context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.profileMyPregnancy,
                      style: context.text.titleMedium,
                    ),
                  ),
                  Icon(Icons.favorite_outline, color: context.colors.primary),
                ],
              ),
              SizedBox(height: AppSpacing.standard),

              if (daysPregnant >= 0)
                Text(
                  l10n.profilePregnancyProgress(weeks, days),
                  style: context.text.headlineSmall?.copyWith(
                    color: context.colors.primary,
                  ),
                )
              else
                Text(
                  l10n.profileDueDatePassed,
                  style: context.text.titleMedium,
                ),

              SizedBox(height: AppSpacing.standard),

              PregnancyInfoRow(
                label: l10n.profileEstimatedDueDate,
                value: dueDate.dateFormat(),
              ),
              SizedBox(height: AppSpacing.tight),
              PregnancyInfoRow(
                label: l10n.profileDatingSource,
                value: datingSource,
              ),
              SizedBox(height: AppSpacing.standard),

              Text(
                l10n.profileDueDateDisclaimer,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _datingSource(PregnancyRecord record, BuildContext context) {
    final l10n = context.profileL10n;

    if (record.providerConfirmedDueDate != null) {
      return l10n.profileDatingProviderConfirmed;
    }

    return switch (record.datingMethod) {
      DatingMethod.lastMenstrualPeriod => l10n.profileDatingLastPeriod,
      DatingMethod.conceptionDate => l10n.profileDatingConception,
      DatingMethod.ivfTransfer => l10n.profileDatingIvf,
      DatingMethod.ultrasound => l10n.profileDatingUltrasound,
      DatingMethod.knownDueDate => l10n.profileDatingUserProvided,
      DatingMethod.providerConfirmed => l10n.profileDatingProviderConfirmed,
      DatingMethod.unknown || null => l10n.profileDatingNotSpecified,
    };
  }
}
