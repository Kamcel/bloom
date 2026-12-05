
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/shared_experiences_table.dart';
import 'package:drift/drift.dart';

part 'shared_experience_dao.g.dart';

@DriftAccessor(tables: [SharedExperiencesTable])
class SharedExperienceDao extends DatabaseAccessor<AppDatabase>
    with _$SharedExperienceDaoMixin {
  SharedExperienceDao(super.db);

  Future<void> upsertExperience(
    SharedExperiencesTableCompanion experience,
  ) {
    return into(sharedExperiencesTable)
        .insertOnConflictUpdate(experience);
  }

  Future<void> upsertExperiences(
    List<SharedExperiencesTableCompanion> experiences,
  ) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        sharedExperiencesTable,
        experiences,
      );
    });
  }

  Future<SharedExperiencesTableData?> getById(String id) {
    return (select(sharedExperiencesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<SharedExperiencesTableData>> getAll() {
    return (select(sharedExperiencesTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.publishedAt),
          ]))
        .get();
  }

  Stream<List<SharedExperiencesTableData>> watchAll() {
    return (select(sharedExperiencesTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.publishedAt),
          ]))
        .watch();
  }

  Future<List<SharedExperiencesTableData>> getByCategory(
    String category,
  ) {
    return (select(sharedExperiencesTable)
          ..where((tbl) => tbl.category.equals(category))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.publishedAt),
          ]))
        .get();
  }

  Future<bool> deleteById(String id) async {
    final rows = await (delete(sharedExperiencesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
