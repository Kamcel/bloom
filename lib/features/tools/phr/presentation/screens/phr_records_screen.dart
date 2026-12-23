import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';
import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_record_detail_screen.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_record_form_screen.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_actions.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_card.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PhrRecordsScreen extends ConsumerWidget {
  const PhrRecordsScreen({super.key, required this.group});

  final PhrRecordGroup group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(phrControllerProvider);
    final records = ref.watch(phrRecordsProvider);
    final l10n = context.phrL10n;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: group.localizedTitle(context),
        actions: [
          PhrAddButton(
            color: group.accent(context),
            onTap: () => startPhrUpload(context, group),
          ),
        ],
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
        data: (all) {
          final items = all.inGroup(group);

          if (items.isEmpty) {
            return AppEmptyView(
              title: l10n.phrEmptyGroupTitle(group.localizedTitle(context)),
              message: l10n.phrEmptyGroupMessage,
              actionLabel: l10n.phrUploadPhotoOrPdf,
              onAction: () => startPhrUpload(context, group),
            );
          }

          return Padding(
            padding: phrScreenInsets,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
              itemCount: items.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: AppSpacing.standard),
              itemBuilder: (context, index) {
                final record = items[index];

                return PhrRecordCard(
                  record: record,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          PhrRecordDetailScreen(recordId: record.id),
                    ),
                  ),
                  onEdit: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PhrRecordFormScreen.edit(record: record),
                    ),
                  ),
                  onDelete: () =>
                      confirmAndDeletePhrRecord(context, ref, record),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
