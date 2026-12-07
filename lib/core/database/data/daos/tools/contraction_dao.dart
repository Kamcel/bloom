
import 'package:drift/drift.dart';

import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/contractions_table.dart';

part 'contraction_dao.g.dart';

@DriftAccessor(tables: [ContractionsTable])
class ContractionDao extends DatabaseAccessor<AppDatabase>
    with _$ContractionDaoMixin {
  ContractionDao(super.db);

  Future<void> insertContraction(
    ContractionsTableCompanion contraction,
  ) {
    return into(contractionsTable).insert(contraction);
  }

  Future<ContractionsTableData?> getContractionById(
    String id,
  ) {
    return (select(contractionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<ContractionsTableData>> getContractionsBySession(
    String sessionId,
  ) {
    return (select(contractionsTable)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.startedAt),
          ]))
        .get();
  }

  Stream<List<ContractionsTableData>> watchContractionsBySession(
    String sessionId,
  ) {
    return (select(contractionsTable)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([
            (tbl) => OrderingTerm.asc(tbl.startedAt),
          ]))
        .watch();
  }

  Future<bool> updateContraction({
    required String id,
    required ContractionsTableCompanion contraction,
  }) async {
    final rows = await (update(contractionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .write(
          contraction.copyWith(
            id: const Value.absent(),
            sessionId: const Value.absent(),
            createdAt: const Value.absent(),
          ),
        );

    return rows > 0;
  }

  Future<bool> deleteContraction(String id) async {
    final rows = await (delete(contractionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
