import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/presentation/controllers/phr_controller.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Confirms, deletes the record row, then deletes its files from disk.
///
/// The calling screen must `ref.watch(phrControllerProvider)` so the
/// auto-dispose controller stays alive while this awaits.
///
/// Returns true if the record was deleted.
Future<bool> confirmAndDeletePhrRecord(
  BuildContext context,
  WidgetRef ref,
  PhrRecord record,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete record?'),
      content: Text(
        'This will remove “${record.title}” and its files from this phone. '
        'This can’t be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  if (confirmed != true) return false;

  try {
    final deleted = await ref
        .read(phrControllerProvider.notifier)
        .deleteRecord(record.id);

    // The data layer only removes rows; the files are ours to clean up.
    if (deleted) {
      await const PhrFileService().deleteFiles(record.attachments);
    }
    return deleted;
  } catch (_) {
    if (context.mounted) {
      showPhrSnack(context, 'Couldn’t delete this record. Try again.');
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
    showPhrSnack(context, 'No app found to open this file.');
  }
}
