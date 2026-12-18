import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_attachment_thumb.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PhrRecordCard extends StatelessWidget {
  const PhrRecordCard({
    super.key,
    required this.record,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final PhrRecord record;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  static const _thumbWidth = 120.0;
  static const _thumbHeight = 132.0;

  @override
  Widget build(BuildContext context) {
    final accent = PhrRecordGroup.forCategory(record.category).accent(context);
    final description = record.description?.trim();
    final hasDescription = description != null && description.isNotEmpty;
    final l10n = context.phrL10n;

    return Material(
      color: context.colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        side: BorderSide(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.standard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      record.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleLarge,
                    ),
                  ),
                  PhrRecordMenuButton(onEdit: onEdit, onDelete: onDelete),
                ],
              ),
              SizedBox(height: AppSpacing.tight),
              SizedBox(
                height: _thumbHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _DateRow(date: record.recordDate, accent: accent),
                          SizedBox(height: AppSpacing.tight),
                          Divider(
                            height: 1,
                            color: context.colors.textSecondary.withValues(
                              alpha: 0.15,
                            ),
                          ),
                          SizedBox(height: AppSpacing.tight),
                          Text(
                            l10n.phrDetails,
                            style: context.text.labelLarge?.copyWith(
                              color: context.colors.textSecondary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.tight),
                          Text(
                            hasDescription
                                ? description
                                : l10n.phrNoExtraDetails,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: AppSpacing.standard),
                    _Thumbnail(record: record, width: _thumbWidth),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  const _DateRow({required this.date, required this.accent});

  final DateTime date;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(kPhrControlRadius),
          ),
          child: Center(
            child: PhosphorIcon(
              PhosphorIconsRegular.calendarBlank,
              color: accent,
              size: 22,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.tight),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.phrL10n.phrDate,
                style: context.text.labelMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              Text(
                formatPhrDate(date),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleSmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.record, required this.width});

  final PhrRecord record;
  final double width;

  @override
  Widget build(BuildContext context) {
    final count = record.attachments.length;
    final l10n = context.phrL10n;

    return SizedBox(
      width: width,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: AppRadius.cardAll,
            child: count == 0
                ? const PhrThumbPlaceholder(
                    icon: PhosphorIconsRegular.fileDashed,
                  )
                : PhrAttachmentThumb(attachment: record.attachments.first),
          ),
          if (count > 0)
            Positioned(
              right: AppSpacing.tight,
              bottom: AppSpacing.tight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: context.colors.textPrimary.withValues(alpha: 0.85),
                ),
                child: Text(
                  count == 1
                      ? l10n.phrPageCountOne
                      : l10n.phrPageCountOther(count),
                  style: context.text.labelSmall?.copyWith(
                    color: context.colors.card,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

enum _RecordAction { edit, delete }

class PhrRecordMenuButton extends StatelessWidget {
  const PhrRecordMenuButton({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;
    final l10n = context.phrL10n;

    return PopupMenuButton<_RecordAction>(
      tooltip: l10n.phrMoreOptions,
      color: context.colors.card,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
      icon: PhosphorIcon(
        PhosphorIconsBold.dotsThree,
        color: context.colors.textPrimary,
      ),
      onSelected: (action) {
        switch (action) {
          case _RecordAction.edit:
            onEdit();
          case _RecordAction.delete:
            onDelete();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _RecordAction.edit,
          child: Row(
            children: [
              PhosphorIcon(
                PhosphorIconsRegular.pencilSimple,
                color: context.colors.textPrimary,
                size: 20,
              ),
              SizedBox(width: AppSpacing.tight),
              Text(l10n.phrEdit),
            ],
          ),
        ),
        PopupMenuItem(
          value: _RecordAction.delete,
          child: Row(
            children: [
              PhosphorIcon(
                PhosphorIconsRegular.trash,
                color: errorColor,
                size: 20,
              ),
              SizedBox(width: AppSpacing.tight),
              Text(l10n.phrDelete, style: TextStyle(color: errorColor)),
            ],
          ),
        ),
      ],
    );
  }
}
