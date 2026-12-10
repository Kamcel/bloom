import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

abstract interface class PreparationChecklistRepository {
  Future<List<PreparationChecklistItem>> getItems();

  Stream<List<PreparationChecklistItem>> watchItems();

  Future<void> setItemCompleted({
    required String itemId,
    required bool isCompleted,
  });

  Future<void> resetProgress();
}
