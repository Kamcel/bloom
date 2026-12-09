// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safety_circle_dao.dart';

// ignore_for_file: type=lint
mixin _$SafetyCircleDaoMixin on DatabaseAccessor<AppDatabase> {
  $SafetyCircleContactsTableTable get safetyCircleContactsTable =>
      attachedDatabase.safetyCircleContactsTable;
  SafetyCircleDaoManager get managers => SafetyCircleDaoManager(this);
}

class SafetyCircleDaoManager {
  final _$SafetyCircleDaoMixin _db;
  SafetyCircleDaoManager(this._db);
  $$SafetyCircleContactsTableTableTableManager get safetyCircleContactsTable =>
      $$SafetyCircleContactsTableTableTableManager(
        _db.attachedDatabase,
        _db.safetyCircleContactsTable,
      );
}
