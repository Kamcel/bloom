// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_experience_dao.dart';

// ignore_for_file: type=lint
mixin _$SharedExperienceDaoMixin on DatabaseAccessor<AppDatabase> {
  $SharedExperiencesTableTable get sharedExperiencesTable =>
      attachedDatabase.sharedExperiencesTable;
  SharedExperienceDaoManager get managers => SharedExperienceDaoManager(this);
}

class SharedExperienceDaoManager {
  final _$SharedExperienceDaoMixin _db;
  SharedExperienceDaoManager(this._db);
  $$SharedExperiencesTableTableTableManager get sharedExperiencesTable =>
      $$SharedExperiencesTableTableTableManager(
        _db.attachedDatabase,
        _db.sharedExperiencesTable,
      );
}
