// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movement_session_dao.dart';

// ignore_for_file: type=lint
mixin _$MovementSessionDaoMixin on DatabaseAccessor<AppDatabase> {
  $MovementSessionsTableTable get movementSessionsTable =>
      attachedDatabase.movementSessionsTable;
  MovementSessionDaoManager get managers => MovementSessionDaoManager(this);
}

class MovementSessionDaoManager {
  final _$MovementSessionDaoMixin _db;
  MovementSessionDaoManager(this._db);
  $$MovementSessionsTableTableTableManager get movementSessionsTable =>
      $$MovementSessionsTableTableTableManager(
        _db.attachedDatabase,
        _db.movementSessionsTable,
      );
}
