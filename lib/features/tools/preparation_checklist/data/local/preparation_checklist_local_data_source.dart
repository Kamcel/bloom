import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/tools/preparation_checklist_dao.dart';
import 'package:bloom/features/tools/preparation_checklist/data/contents/preparation_checklist_catalog.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

abstract interface class PreparationChecklistLocalDataSource {
  Future<List<PreparationChecklistItem>> getItems();

  Stream<List<PreparationChecklistItem>> watchItems();

  Future<void> setItemCompleted({
    required String itemId,
    required bool isCompleted,
  });

  Future<void> resetProgress();
}

class PreparationChecklistLocalDataSourceImpl
    implements PreparationChecklistLocalDataSource {
  PreparationChecklistLocalDataSourceImpl({
    required PreparationChecklistDao dao,
  }) : _dao = dao;

  final PreparationChecklistDao _dao;

  @override
  Future<List<PreparationChecklistItem>> getItems() async {
    final progress = await _dao.getAllProgress();
    return _mergeProgress(progress);
  }

  @override
  Stream<List<PreparationChecklistItem>> watchItems() {
    return _dao.watchAllProgress().map(_mergeProgress);
  }

  @override
  Future<void> setItemCompleted({
    required String itemId,
    required bool isCompleted,
  }) async {
    final exists = preparationChecklistCatalog.any((item) => item.id == itemId);

    if (!exists) {
      throw ArgumentError.value(itemId, 'itemId', 'Unknown checklist item.');
    }

    await _dao.setCompletion(
      itemId: itemId,
      isCompleted: isCompleted,
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> resetProgress() => _dao.resetProgress();

  List<PreparationChecklistItem> _mergeProgress(
    List<PreparationChecklistProgressTableData> progressRows,
  ) {
    final progressById = {for (final row in progressRows) row.itemId: row};

    return preparationChecklistCatalog
        .map((item) {
          final progress = progressById[item.id];

          if (progress == null) return item;

          return item.copyWith(
            isCompleted: progress.isCompleted,
            completedAt: progress.completedAt,
            clearCompletedAt: progress.completedAt == null,
          );
        })
        .toList(growable: false);
  }
}
