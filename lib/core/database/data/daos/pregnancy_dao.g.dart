// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_dao.dart';

// ignore_for_file: type=lint
mixin _$PregnancyDaoMixin on DatabaseAccessor<AppDatabase> {
  $PregnancyTableTable get pregnancyTable => attachedDatabase.pregnancyTable;
  PregnancyDaoManager get managers => PregnancyDaoManager(this);
}

class PregnancyDaoManager {
  final _$PregnancyDaoMixin _db;
  PregnancyDaoManager(this._db);
  $$PregnancyTableTableTableManager get pregnancyTable =>
      $$PregnancyTableTableTableManager(
        _db.attachedDatabase,
        _db.pregnancyTable,
      );
}
