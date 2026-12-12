import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';

import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_record_detail_screen.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_record_form_screen.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_actions.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_card.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_flow.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Every record in one [PhrRecordGroup], newest first.
///
/// Filters `phrRecordsProvider` in the UI rather than using
/// `phrRecordsByCategoryProvider`, because "Other Records" spans four
/// categories and that provider takes exactly one.
class PhrRecordsScreen extends ConsumerWidget {
  const PhrRecordsScreen({super.key, required this.group});

  final PhrRecordGroup group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auto-dispose controller alive while delete is awaiting.
    ref.watch(phrControllerProvider);
    final records = ref.watch(phrRecordsProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: group.title,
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
          message: '$error',
        ),
        data: (all) {
          final items = all.inGroup(group);

          if (items.isEmpty) {
            return AppEmptyView(
              title: 'No ${group.title.toLowerCase()} yet',
              message: group.subtitle,
              actionLabel: 'Upload a photo or PDF',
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
