import 'package:bloom/features/tools/phr/presentation/screens/phr_record_form_screen.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_sheet.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

/// Shows the source sheet, picks files, and handles failures.
///
/// Returns null if the user cancelled or something failed (a snackbar is
/// already shown for failures). Returns a result with an empty list if every
/// picked file was unsupported.
Future<PhrPickResult?> pickPhrAttachments(
  BuildContext context, {
  required String recordId,
}) async {
  const fileService = PhrFileService();

  final source = await showPhrUploadSheet(context);
  if (source == null || !context.mounted) return null;

  try {
    final result = await fileService.pick(source: source, recordId: recordId);

    if (!context.mounted) {
      await fileService.deleteFiles(result.attachments);
      return null;
    }

    if (result.skipped > 0) {
      showPhrSnack(context, 'Only JPG, PNG and PDF files are supported.');
    }
    return result;
  } catch (_) {
    if (context.mounted) {
      showPhrSnack(
        context,
        'Couldn’t open that source. Check app permissions and try again.',
      );
    }
    return null;
  }
}

/// Entry point for every "upload" / "+" button.
///
/// The record id is generated up front so attachments can be tagged with it
/// before the record exists in the database.
Future<void> startPhrUpload(BuildContext context, PhrRecordGroup group) async {
  final recordId = const Uuid().v4();

  final result = await pickPhrAttachments(context, recordId: recordId);
  if (result == null || result.attachments.isEmpty || !context.mounted) return;

  await Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => PhrRecordFormScreen.create(
        group: group,
        recordId: recordId,
        attachments: result.attachments,
      ),
    ),
  );
}
