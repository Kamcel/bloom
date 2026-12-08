
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';

abstract interface class PhrRepository {
  Future<void> createRecord(PhrRecord record);

  Future<PhrRecord?> getRecordById(String id);

  Future<List<PhrRecord>> getAllRecords();

  Stream<List<PhrRecord>> watchAllRecords();

  Future<List<PhrRecord>> getRecordsByCategory(
    PhrRecordCategory category,
  );

  Stream<List<PhrRecord>> watchRecordsByCategory(
    PhrRecordCategory category,
  );

  Future<bool> updateRecord(PhrRecord record);

  Future<bool> deleteRecord(String id);

  Future<List<PhrAttachment>> getAttachmentsByRecord(
    String recordId,
  );

  Future<void> addAttachment(PhrAttachment attachment);

  Future<bool> updateAttachment(PhrAttachment attachment);

  Future<bool> deleteAttachment(String id);
}
