// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calm_session_dao.dart';

// ignore_for_file: type=lint
mixin _$CalmSessionDaoMixin on DatabaseAccessor<AppDatabase> {
  $CalmSessionsTableTable get calmSessionsTable =>
      attachedDatabase.calmSessionsTable;
  CalmSessionDaoManager get managers => CalmSessionDaoManager(this);
}

class CalmSessionDaoManager {
  final _$CalmSessionDaoMixin _db;
  CalmSessionDaoManager(this._db);
  $$CalmSessionsTableTableTableManager get calmSessionsTable =>
      $$CalmSessionsTableTableTableManager(
        _db.attachedDatabase,
        _db.calmSessionsTable,
      );
}
