import 'package:bloom/features/tools/phr/presentation/screens/phr_record_form_screen.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_file_service.dart';
import 'package:bloom/features/tools/phr/presentation/utils/phr_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_record_group.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_upload_sheet.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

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
      showPhrSnack(context, context.phrL10n.phrOnlySupportedFormats);
    }

    return result;
  } catch (_) {
    if (context.mounted) {
      showPhrSnack(context, context.phrL10n.phrUploadSourceError);
    }
    return null;
  }
}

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
