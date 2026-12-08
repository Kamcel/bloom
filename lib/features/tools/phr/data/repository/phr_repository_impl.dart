
import 'package:bloom/features/tools/phr/data/local/phr_local_data_source.dart';
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';

import 'phr_repository.dart';

class PhrRepositoryImpl implements PhrRepository {
  const PhrRepositoryImpl({
    required PhrLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final PhrLocalDataSource _localDataSource;

  @override
  Future<void> createRecord(PhrRecord record) {
    return _localDataSource.createRecord(record);
  }

  @override
  Future<PhrRecord?> getRecordById(String id) {
    return _localDataSource.getRecordById(id);
  }

  @override
  Future<List<PhrRecord>> getAllRecords() {
    return _localDataSource.getAllRecords();
  }

  @override
  Stream<List<PhrRecord>> watchAllRecords() {
    return _localDataSource.watchAllRecords();
  }

  @override
  Future<List<PhrRecord>> getRecordsByCategory(
    PhrRecordCategory category,
  ) {
    return _localDataSource.getRecordsByCategory(category);
  }

  @override
  Stream<List<PhrRecord>> watchRecordsByCategory(
    PhrRecordCategory category,
  ) {
    return _localDataSource.watchRecordsByCategory(category);
  }

  @override
  Future<bool> updateRecord(PhrRecord record) {
    return _localDataSource.updateRecord(record);
  }

  @override
  Future<bool> deleteRecord(String id) {
    return _localDataSource.deleteRecord(id);
  }

  @override
  Future<List<PhrAttachment>> getAttachmentsByRecord(
    String recordId,
  ) {
    return _localDataSource.getAttachmentsByRecord(recordId);
  }

  @override
  Future<void> addAttachment(PhrAttachment attachment) {
    return _localDataSource.addAttachment(attachment);
  }

  @override
  Future<bool> updateAttachment(PhrAttachment attachment) {
    return _localDataSource.updateAttachment(attachment);
  }

  @override
  Future<bool> deleteAttachment(String id) {
    return _localDataSource.deleteAttachment(id);
  }
}
