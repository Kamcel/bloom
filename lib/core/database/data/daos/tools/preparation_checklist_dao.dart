import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/preparation_checklist_progress_table.dart';
import 'package:drift/drift.dart';

part 'preparation_checklist_dao.g.dart';

@DriftAccessor(tables: [PreparationChecklistProgressTable])
class PreparationChecklistDao extends DatabaseAccessor<AppDatabase>
    with _$PreparationChecklistDaoMixin {
  PreparationChecklistDao(super.db);

  Future<List<PreparationChecklistProgressTableData>> getAllProgress() {
    return select(preparationChecklistProgressTable).get();
  }

  Stream<List<PreparationChecklistProgressTableData>> watchAllProgress() {
    return select(preparationChecklistProgressTable).watch();
  }

  Future<PreparationChecklistProgressTableData?> getProgress(String itemId) {
    return (select(
      preparationChecklistProgressTable,
    )..where((table) => table.itemId.equals(itemId))).getSingleOrNull();
  }

  Future<void> setCompletion({
    required String itemId,
    required bool isCompleted,
    required DateTime updatedAt,
  }) {
    return into(preparationChecklistProgressTable).insertOnConflictUpdate(
      PreparationChecklistProgressTableCompanion.insert(
        itemId: itemId,
        isCompleted: Value(isCompleted),
        completedAt: Value(isCompleted ? updatedAt : null),
        updatedAt: updatedAt,
      ),
    );
  }

  Future<void> resetProgress() {
    return delete(preparationChecklistProgressTable).go();
  }
}
