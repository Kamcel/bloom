// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baby_movement_dao.dart';

// ignore_for_file: type=lint
mixin _$BabyMovementDaoMixin on DatabaseAccessor<AppDatabase> {
  $MovementSessionsTableTable get movementSessionsTable =>
      attachedDatabase.movementSessionsTable;
  $BabyMovementsTableTable get babyMovementsTable =>
      attachedDatabase.babyMovementsTable;
  BabyMovementDaoManager get managers => BabyMovementDaoManager(this);
}

class BabyMovementDaoManager {
  final _$BabyMovementDaoMixin _db;
  BabyMovementDaoManager(this._db);
  $$MovementSessionsTableTableTableManager get movementSessionsTable =>
      $$MovementSessionsTableTableTableManager(
        _db.attachedDatabase,
        _db.movementSessionsTable,
      );
  $$BabyMovementsTableTableTableManager get babyMovementsTable =>
      $$BabyMovementsTableTableTableManager(
        _db.attachedDatabase,
        _db.babyMovementsTable,
      );
}
