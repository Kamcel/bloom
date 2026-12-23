import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_records_screen.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_category_card.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PhrHomeScreen extends ConsumerWidget {
  const PhrHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(phrRecordsProvider);
    final l10n = context.phrL10n;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: l10n.phrTitle,
        showBack: true,
        showSkip: false,
      ),
      body: records.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(phrRecordsProvider),
          message: BloomErrorMessage.from(error),
        ),
        data: (all) => Padding(
          padding: phrScreenInsets,
          child: SafeArea(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
              children: [
                _TipBanner(message: l10n.phrTipBanner),
                SizedBox(height: AppSpacing.standard),
                for (final group in PhrRecordGroup.values) ...[
                  PhrCategoryCard(
                    group: group,
                    count: all.inGroup(group).length,
                    onUpload: () => startPhrUpload(context, group),
                    onViewAll: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => PhrRecordsScreen(group: group),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.standard),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TipBanner extends StatelessWidget {
  const _TipBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: AppColor.mutedRose.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColor.mutedRose.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsBold.check,
                color: AppColor.mutedRose,
                size: 22,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Text(
              message,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
