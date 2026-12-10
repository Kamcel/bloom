import 'dart:io';

import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

enum PhrUploadSource { camera, images, pdf }

/// [skipped] counts files rejected for being outside JPG / PNG / PDF.
typedef PhrPickResult = ({List<PhrAttachment> attachments, int skipped});

/// Sits between the pickers and the data layer.
///
/// Flow: pick -> copy into app storage -> build [PhrAttachment] (metadata).
/// The controller then persists that metadata; this class never touches the DB.
class PhrFileService {
  const PhrFileService();

  static const _uuid = Uuid();

  static const _mimeByExtension = {
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.png': 'image/png',
    '.webp': 'image/webp',
    '.pdf': 'application/pdf',
  };

  /// Picks files from [source] and copies each into
  /// `<app documents>/phr/<recordId>/<attachmentId>.<ext>`.
  ///
  /// Returns attachments already tagged with [recordId], so they can go
  /// straight into `PhrRecord.attachments` or `addAttachment`.
  Future<PhrPickResult> pick({
    required PhrUploadSource source,
    required String recordId,
  }) async {
    final picked = await _pickPaths(source);

    final root = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(root.path, 'phr', recordId));
    await folder.create(recursive: true);

    final attachments = <PhrAttachment>[];
    var skipped = 0;

    for (final file in picked) {
      final extension = p.extension(file.path).toLowerCase();
      final mimeType = _mimeByExtension[extension];

      if (mimeType == null) {
        skipped++;
        continue;
      }

      final id = _uuid.v4();
      final saved = await File(file.path)
          .copy(p.join(folder.path, '$id$extension'));

      attachments.add(
        PhrAttachment(
          id: id,
          recordId: recordId,
          fileName: file.name,
          localPath: saved.path,
          mimeType: mimeType,
          sizeBytes: await saved.length(),
          createdAt: DateTime.now(),
        ),
      );
    }

    return (attachments: attachments, skipped: skipped);
  }

  /// Removes the files behind [attachments] from disk. Never throws.
  Future<void> deleteFiles(Iterable<PhrAttachment> attachments) async {
    for (final attachment in attachments) {
      try {
        final file = File(attachment.localPath);
        if (await file.exists()) await file.delete();
      } catch (_) {
        // A leftover file is harmless; don't block the UI on it.
      }
    }
  }

  /// Opens the file in the system viewer. Returns false if nothing could open it.
  Future<bool> open(PhrAttachment attachment) async {
    final result = await OpenFilex.open(
      attachment.localPath,
      type: attachment.mimeType,
    );
    return result.type == ResultType.done;
  }

  Future<List<({String path, String name})>> _pickPaths(
    PhrUploadSource source,
  ) async {
    switch (source) {
      case PhrUploadSource.camera:
        final shot = await ImagePicker().pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );
        return [if (shot != null) (path: shot.path, name: shot.name)];

      case PhrUploadSource.images:
        final shots = await ImagePicker().pickMultiImage(imageQuality: 85);
        return [for (final shot in shots) (path: shot.path, name: shot.name)];

      case PhrUploadSource.pdf:
        // file_picker 12+: static call, multi-select by default,
        // returns an empty list when cancelled.
        final files = await FilePicker.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf'],
        );
        return [
          for (final file in files)
            if (file.path != null) (path: file.path!, name: file.name),
        ];
    }
  }
}
