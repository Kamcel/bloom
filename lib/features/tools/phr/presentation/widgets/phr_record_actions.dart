import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<bool> confirmAndDeletePhrRecord(
  BuildContext context,
  WidgetRef ref,
  PhrRecord record,
) async {
  final l10n = context.phrL10n;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.phrDeleteRecordTitle),
      content: Text(l10n.phrDeleteRecordMessage(record.title)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.phrCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          child: Text(l10n.phrDelete),
        ),
      ],
    ),
  );

  if (confirmed != true) return false;

  try {
    final deleted = await ref
        .read(phrControllerProvider.notifier)
        .deleteRecord(record.id);

    if (deleted) {
      await const PhrFileService().deleteFiles(record.attachments);
    }
    return deleted;
  } catch (_) {
    if (context.mounted) {
      showPhrSnack(context, l10n.phrDeleteError);
    }
    return false;
  }
}

Future<void> openPhrAttachment(
  BuildContext context,
  PhrAttachment attachment,
) async {
  final opened = await const PhrFileService().open(attachment);
  if (!opened && context.mounted) {
    showPhrSnack(context, context.phrL10n.phrOpenFileError);
  }
}
