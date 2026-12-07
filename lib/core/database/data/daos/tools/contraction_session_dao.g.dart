// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contraction_session_dao.dart';

// ignore_for_file: type=lint
mixin _$ContractionSessionDaoMixin on DatabaseAccessor<AppDatabase> {
  $ContractionSessionsTableTable get contractionSessionsTable =>
      attachedDatabase.contractionSessionsTable;
  ContractionSessionDaoManager get managers =>
      ContractionSessionDaoManager(this);
}

class ContractionSessionDaoManager {
  final _$ContractionSessionDaoMixin _db;
  ContractionSessionDaoManager(this._db);
  $$ContractionSessionsTableTableTableManager get contractionSessionsTable =>
      $$ContractionSessionsTableTableTableManager(
        _db.attachedDatabase,
        _db.contractionSessionsTable,
      );
}
