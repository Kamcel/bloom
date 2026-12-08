
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/phr_attachments_table.dart';
import 'package:bloom/core/database/tables/phr_records_table.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:drift/drift.dart';

part 'phr_record_dao.g.dart';

@DriftAccessor(
  tables: [
    PhrRecordsTable,
    PhrAttachmentsTable,
  ],
)
class PhrRecordDao extends DatabaseAccessor<AppDatabase>
    with _$PhrRecordDaoMixin {
  PhrRecordDao(super.db);

  // --------------------------------------------------
  // RECORDS
  // --------------------------------------------------

  Future<void> insertRecord(PhrRecordsTableCompanion record) {
    return into(phrRecordsTable).insert(record);
  }

  Future<PhrRecordsTableData?> getRecordById(String id) {
    return (select(
      phrRecordsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<PhrRecordsTableData>> getAllRecords() {
    return (select(phrRecordsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.recordDate),
          ]))
        .get();
  }

  Stream<List<PhrRecordsTableData>> watchAllRecords() {
    return (select(phrRecordsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.recordDate),
          ]))
        .watch();
  }

  Future<List<PhrRecordsTableData>> getRecordsByCategory(
    PhrRecordCategory category,
  ) {
    return (select(phrRecordsTable)
          ..where((tbl) => tbl.category.equals(category))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.recordDate),
          ]))
        .get();
  }

  Stream<List<PhrRecordsTableData>> watchRecordsByCategory(
    PhrRecordCategory category,
  ) {
    return (select(phrRecordsTable)
          ..where((tbl) => tbl.category.equals(category))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.recordDate),
          ]))
        .watch();
  }

  Future<bool> updateRecord({
    required String id,
    required PhrRecordsTableCompanion record,
  }) async {
    final rows = await (update(
      phrRecordsTable,
    )..where((tbl) => tbl.id.equals(id))).write(
      record.copyWith(
        id: const Value.absent(),
        createdAt: const Value.absent(),
      ),
    );

    return rows > 0;
  }

  Future<bool> deleteRecord(String id) async {
    final rows = await (delete(
      phrRecordsTable,
    )..where((tbl) => tbl.id.equals(id))).go();

    return rows > 0;
  }

  // --------------------------------------------------
  // ATTACHMENTS
  // --------------------------------------------------

  Future<void> insertAttachment(
    PhrAttachmentsTableCompanion attachment,
  ) {
    return into(phrAttachmentsTable).insert(attachment);
  }

  Future<PhrAttachmentsTableData?> getAttachmentById(String id) {
    return (select(
      phrAttachmentsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<PhrAttachmentsTableData>> getAttachmentsByRecord(
    String recordId,
  ) {
    return (select(phrAttachmentsTable)
          ..where((tbl) => tbl.recordId.equals(recordId))
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.createdAt),
          ]))
        .get();
  }

  Stream<List<PhrAttachmentsTableData>> watchAttachmentsByRecord(
    String recordId,
  ) {
    return (select(phrAttachmentsTable)
          ..where((tbl) => tbl.recordId.equals(recordId))
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.createdAt),
          ]))
        .watch();
  }

  Future<bool> updateAttachment({
    required String id,
    required PhrAttachmentsTableCompanion attachment,
  }) async {
    final rows = await (update(
      phrAttachmentsTable,
    )..where((tbl) => tbl.id.equals(id))).write(
      attachment.copyWith(
        id: const Value.absent(),
        recordId: const Value.absent(),
        createdAt: const Value.absent(),
      ),
    );

    return rows > 0;
  }

  Future<bool> deleteAttachment(String id) async {
    final rows = await (delete(
      phrAttachmentsTable,
    )..where((tbl) => tbl.id.equals(id))).go();

    return rows > 0;
  }

  Future<int> deleteAttachmentsByRecord(String recordId) {
    return (delete(
      phrAttachmentsTable,
    )..where((tbl) => tbl.recordId.equals(recordId))).go();
  }
}
