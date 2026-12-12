import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';

import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';
import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_record_form_screen.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_attachment_thumb.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_actions.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_card.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// One record in full. Reads `phrRecordByIdProvider`, which the controller
/// invalidates after edits, so this refreshes itself after the form saves.
class PhrRecordDetailScreen extends ConsumerWidget {
  const PhrRecordDetailScreen({super.key, required this.recordId});

  final String recordId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auto-dispose controller alive while delete is awaiting.
    ref.watch(phrControllerProvider);
    final async = ref.watch(phrRecordByIdProvider(recordId));
    final record = async.value;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: 'Record details',
        actions: [
          if (record != null)
            PhrRecordMenuButton(
              onEdit: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PhrRecordFormScreen.edit(record: record),
                ),
              ),
              onDelete: () async {
                final deleted = await confirmAndDeletePhrRecord(
                  context,
                  ref,
                  record,
                );
                if (deleted && context.mounted) Navigator.of(context).pop();
              },
            ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: async.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(phrRecordByIdProvider(recordId)),
          message: '$error',
        ),
        data: (record) {
          if (record == null) {
            return const AppEmptyView(
              title: 'Record not found',
              message: 'It may have been deleted.',
            );
          }
          return _Body(record: record);
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.record});

  final PhrRecord record;

  @override
  Widget build(BuildContext context) {
    final group = PhrRecordGroup.forCategory(record.category);
    final accent = group.accent(context);
    final description = record.description?.trim();
    final hasDescription = description != null && description.isNotEmpty;

    return SingleChildScrollView(
      padding: phrScreenInsets.add(
        EdgeInsets.symmetric(vertical: AppSpacing.standard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(record.title, style: context.text.headlineSmall),
          SizedBox(height: AppSpacing.tight),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: accent.withValues(alpha: 0.12),
                ),
                child: Text(
                  record.category.label,
                  style: context.text.labelMedium?.copyWith(color: accent),
                ),
              ),
              SizedBox(width: AppSpacing.standard),
              PhosphorIcon(
                PhosphorIconsRegular.calendarBlank,
                size: 18,
                color: context.colors.textSecondary,
              ),
              SizedBox(width: AppSpacing.tight),
              Text(
                formatPhrDate(record.recordDate),
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.group),
          Text('Details', style: context.text.titleMedium),
          SizedBox(height: AppSpacing.tight),
          Text(
            hasDescription ? description : 'No extra details',
            style: context.text.bodyMedium?.copyWith(
              color: hasDescription
                  ? context.colors.textPrimary
                  : context.colors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.group),
          Text(
            'Files (${record.attachments.length})',
            style: context.text.titleMedium,
          ),
          SizedBox(height: AppSpacing.standard),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppSpacing.standard,
            crossAxisSpacing: AppSpacing.standard,
            childAspectRatio: 0.82,
            children: [
              for (final attachment in record.attachments)
                _AttachmentTile(
                  attachment: attachment,
                  onTap: () => openPhrAttachment(context, attachment),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  const _AttachmentTile({required this.attachment, required this.onTap});

  final PhrAttachment attachment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox.expand(
              child: ClipRRect(
                borderRadius: AppRadius.cardAll,
                child: PhrAttachmentThumb(attachment: attachment),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            attachment.fileName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelLarge,
          ),
          Text(
            formatPhrFileSize(attachment.sizeBytes),
            style: context.text.labelSmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
