
import 'package:bloom/core/database/data/daos/phr_record_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:drift/drift.dart';

abstract interface class PhrLocalDataSource {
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

class PhrLocalDataSourceImpl implements PhrLocalDataSource {
  PhrLocalDataSourceImpl({
    required PhrRecordDao recordDao,
  }) : _recordDao = recordDao;

  final PhrRecordDao _recordDao;

  // CREATE

  @override
  Future<void> createRecord(PhrRecord record) async {
    await _recordDao.db.transaction(() async {
      await _recordDao.insertRecord(
        PhrRecordsTableCompanion.insert(
          id: record.id,
          title: record.title,
          category: record.category,
          recordDate: record.recordDate,
          description: Value(record.description),
          createdAt: record.createdAt,
          updatedAt: record.updatedAt,
        ),
      );

      for (final attachment in record.attachments) {
        await _recordDao.insertAttachment(
          PhrAttachmentsTableCompanion.insert(
            id: attachment.id,
            recordId: record.id,
            fileName: attachment.fileName,
            localPath: attachment.localPath,
            mimeType: attachment.mimeType,
            sizeBytes: attachment.sizeBytes,
            createdAt: attachment.createdAt,
          ),
        );
      }
    });
  }

  // READ

  @override
  Future<PhrRecord?> getRecordById(String id) async {
    final result = await _recordDao.getRecordById(id);

    if (result == null) return null;

    return _toRecordModel(result);
  }

  @override
  Future<List<PhrRecord>> getAllRecords() async {
    final results = await _recordDao.getAllRecords();

    return Future.wait(results.map(_toRecordModel));
  }

  @override
  Stream<List<PhrRecord>> watchAllRecords() {
    return _recordDao.watchAllRecords().asyncMap((records) {
      return Future.wait(records.map(_toRecordModel));
    });
  }

  @override
  Future<List<PhrRecord>> getRecordsByCategory(
    PhrRecordCategory category,
  ) async {
    final results = await _recordDao.getRecordsByCategory(category);

    return Future.wait(results.map(_toRecordModel));
  }

  @override
  Stream<List<PhrRecord>> watchRecordsByCategory(
    PhrRecordCategory category,
  ) {
    return _recordDao
        .watchRecordsByCategory(category)
        .asyncMap((records) {
          return Future.wait(records.map(_toRecordModel));
        });
  }

  // UPDATE

  @override
  Future<bool> updateRecord(PhrRecord record) {
    return _recordDao.updateRecord(
      id: record.id,
      record: PhrRecordsTableCompanion(
        title: Value(record.title),
        category: Value(record.category),
        recordDate: Value(record.recordDate),
        description: Value(record.description),
        updatedAt: Value(record.updatedAt),
      ),
    );
  }

  // DELETE

  @override
  Future<bool> deleteRecord(String id) {
    return _recordDao.deleteRecord(id);
  }

  // ATTACHMENTS

  @override
  Future<List<PhrAttachment>> getAttachmentsByRecord(
    String recordId,
  ) async {
    final results = await _recordDao.getAttachmentsByRecord(recordId);

    return results.map(_toAttachmentModel).toList();
  }

  @override
  Future<void> addAttachment(PhrAttachment attachment) {
    return _recordDao.insertAttachment(
      PhrAttachmentsTableCompanion.insert(
        id: attachment.id,
        recordId: attachment.recordId,
        fileName: attachment.fileName,
        localPath: attachment.localPath,
        mimeType: attachment.mimeType,
        sizeBytes: attachment.sizeBytes,
        createdAt: attachment.createdAt,
      ),
    );
  }

  @override
  Future<bool> updateAttachment(PhrAttachment attachment) {
    return _recordDao.updateAttachment(
      id: attachment.id,
      attachment: PhrAttachmentsTableCompanion(
        fileName: Value(attachment.fileName),
        localPath: Value(attachment.localPath),
        mimeType: Value(attachment.mimeType),
        sizeBytes: Value(attachment.sizeBytes),
      ),
    );
  }

  @override
  Future<bool> deleteAttachment(String id) {
    return _recordDao.deleteAttachment(id);
  }

  // MODEL MAPPERS

  Future<PhrRecord> _toRecordModel(
    PhrRecordsTableData data,
  ) async {
    final attachments = await getAttachmentsByRecord(data.id);

    return PhrRecord(
      id: data.id,
      title: data.title,
      category: data.category,
      recordDate: data.recordDate,
      description: data.description,
      attachments: attachments,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }

  PhrAttachment _toAttachmentModel(
    PhrAttachmentsTableData data,
  ) {
    return PhrAttachment(
      id: data.id,
      recordId: data.recordId,
      fileName: data.fileName,
      localPath: data.localPath,
      mimeType: data.mimeType,
      sizeBytes: data.sizeBytes,
      createdAt: data.createdAt,
    );
  }
}
