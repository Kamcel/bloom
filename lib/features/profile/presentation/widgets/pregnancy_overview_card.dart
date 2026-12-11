import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/profile/presentation/providers/profile_pregnancy_provider.dart';
import 'package:bloom/features/profile/presentation/widgets/pregnancy_info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PregnancyOverviewCard extends ConsumerWidget {
  const PregnancyOverviewCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pregnancy = ref.watch(profilePregnancyProvider);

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
          'Pregnancy information is currently unavailable.',
          style: context.text.bodyMedium,
        ),
        data: (record) {
          if (record == null || record.effectiveDueDate == null) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My pregnancy', style: context.text.titleMedium),
                SizedBox(height: AppSpacing.tight),
                Text(
                  'Your pregnancy information hasn’t been added yet.',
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

          final datingSource = _datingSource(record);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'My pregnancy',
                      style: context.text.titleMedium,
                    ),
                  ),
                  Icon(Icons.favorite_outline, color: context.colors.primary),
                ],
              ),
              SizedBox(height: AppSpacing.standard),

              if (daysPregnant >= 0)
                Text(
                  '$weeks weeks, $days days',
                  style: context.text.headlineSmall?.copyWith(
                    color: context.colors.primary,
                  ),
                )
              else
                Text(
                  'Estimated due date has passed',
                  style: context.text.titleMedium,
                ),

              SizedBox(height: AppSpacing.standard),

              PregnancyInfoRow(
                label: 'Estimated due date',
                value: dueDate.dateFormat(),
              ),
              SizedBox(height: AppSpacing.tight),
              PregnancyInfoRow(label: 'Dating source', value: datingSource),
              SizedBox(height: AppSpacing.standard),

              Text(
                'Your due date is an estimate. Your healthcare '
                'provider can confirm or update it.',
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

  String _datingSource(PregnancyRecord record) {
    if (record.providerConfirmedDueDate != null) {
      return 'Provider-confirmed';
    }

    return switch (record.datingMethod) {
      DatingMethod.lastMenstrualPeriod => 'Last menstrual period',
      DatingMethod.conceptionDate => 'Conception date',
      DatingMethod.ivfTransfer => 'IVF transfer',
      DatingMethod.ultrasound => 'Ultrasound',
      DatingMethod.knownDueDate => 'User-provided due date',
      DatingMethod.providerConfirmed => 'Provider-confirmed',
      DatingMethod.unknown || null => 'Not specified',
    };
  }
}
