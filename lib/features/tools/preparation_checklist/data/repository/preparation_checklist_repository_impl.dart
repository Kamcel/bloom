import 'package:bloom/features/tools/preparation_checklist/data/local/preparation_checklist_local_data_source.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

import 'preparation_checklist_repository.dart';

class PreparationChecklistRepositoryImpl
    implements PreparationChecklistRepository {
  const PreparationChecklistRepositoryImpl({
    required PreparationChecklistLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final PreparationChecklistLocalDataSource _localDataSource;

  @override
  Future<List<PreparationChecklistItem>> getItems() =>
      _localDataSource.getItems();

  @override
  Stream<List<PreparationChecklistItem>> watchItems() =>
      _localDataSource.watchItems();

  @override
  Future<void> setItemCompleted({
    required String itemId,
    required bool isCompleted,
  }) {
    return _localDataSource.setItemCompleted(
      itemId: itemId,
      isCompleted: isCompleted,
    );
  }

  @override
  Future<void> resetProgress() => _localDataSource.resetProgress();
}
