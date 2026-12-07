// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contraction_dao.dart';

// ignore_for_file: type=lint
mixin _$ContractionDaoMixin on DatabaseAccessor<AppDatabase> {
  $ContractionSessionsTableTable get contractionSessionsTable =>
      attachedDatabase.contractionSessionsTable;
  $ContractionsTableTable get contractionsTable =>
      attachedDatabase.contractionsTable;
  ContractionDaoManager get managers => ContractionDaoManager(this);
}

class ContractionDaoManager {
  final _$ContractionDaoMixin _db;
  ContractionDaoManager(this._db);
  $$ContractionSessionsTableTableTableManager get contractionSessionsTable =>
      $$ContractionSessionsTableTableTableManager(
        _db.attachedDatabase,
        _db.contractionSessionsTable,
      );
  $$ContractionsTableTableTableManager get contractionsTable =>
      $$ContractionsTableTableTableManager(
        _db.attachedDatabase,
        _db.contractionsTable,
      );
}
