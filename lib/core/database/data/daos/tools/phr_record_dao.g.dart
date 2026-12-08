// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phr_record_dao.dart';

// ignore_for_file: type=lint
mixin _$PhrRecordDaoMixin on DatabaseAccessor<AppDatabase> {
  $PhrRecordsTableTable get phrRecordsTable => attachedDatabase.phrRecordsTable;
  $PhrAttachmentsTableTable get phrAttachmentsTable =>
      attachedDatabase.phrAttachmentsTable;
  PhrRecordDaoManager get managers => PhrRecordDaoManager(this);
}

class PhrRecordDaoManager {
  final _$PhrRecordDaoMixin _db;
  PhrRecordDaoManager(this._db);
  $$PhrRecordsTableTableTableManager get phrRecordsTable =>
      $$PhrRecordsTableTableTableManager(
        _db.attachedDatabase,
        _db.phrRecordsTable,
      );
  $$PhrAttachmentsTableTableTableManager get phrAttachmentsTable =>
      $$PhrAttachmentsTableTableTableManager(
        _db.attachedDatabase,
        _db.phrAttachmentsTable,
      );
}
