
import 'package:freezed_annotation/freezed_annotation.dart';

part 'phr_attachment.freezed.dart';

@freezed
abstract class PhrAttachment with _$PhrAttachment {
  const factory PhrAttachment({
    required String id,
    required String recordId,
    required String fileName,
    required String localPath,
    required String mimeType,
    required int sizeBytes,
    required DateTime createdAt,
  }) = _PhrAttachment;
}
