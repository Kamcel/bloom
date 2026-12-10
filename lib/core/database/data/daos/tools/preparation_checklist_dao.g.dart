// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preparation_checklist_dao.dart';

// ignore_for_file: type=lint
mixin _$PreparationChecklistDaoMixin on DatabaseAccessor<AppDatabase> {
  $PreparationChecklistProgressTableTable
  get preparationChecklistProgressTable =>
      attachedDatabase.preparationChecklistProgressTable;
  PreparationChecklistDaoManager get managers =>
      PreparationChecklistDaoManager(this);
}

class PreparationChecklistDaoManager {
  final _$PreparationChecklistDaoMixin _db;
  PreparationChecklistDaoManager(this._db);
  $$PreparationChecklistProgressTableTableTableManager
  get preparationChecklistProgressTable =>
      $$PreparationChecklistProgressTableTableTableManager(
        _db.attachedDatabase,
        _db.preparationChecklistProgressTable,
      );
}
