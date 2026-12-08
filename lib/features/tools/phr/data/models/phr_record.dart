
import 'package:freezed_annotation/freezed_annotation.dart';

import 'phr_attachment.dart';
import 'phr_record_category.dart';

part 'phr_record.freezed.dart';

@freezed
abstract class PhrRecord with _$PhrRecord {
  const factory PhrRecord({
    required String id,
    required String title,
    required PhrRecordCategory category,
    required DateTime recordDate,
    String? description,
    @Default([]) List<PhrAttachment> attachments,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PhrRecord;
}
