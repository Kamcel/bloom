import 'package:bloom/core/database/data/daos/tools/preparation_checklist_dao.dart';
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/tools/preparation_checklist/data/local/preparation_checklist_local_data_source.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';
import 'package:bloom/features/tools/preparation_checklist/data/repository/preparation_checklist_repository.dart';
import 'package:bloom/features/tools/preparation_checklist/data/repository/preparation_checklist_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'preparation_checklist_provider.g.dart';

@riverpod
PreparationChecklistDao preparationChecklistDao(Ref ref) {
  return ref.watch(appDatabaseProvider).preparationChecklistDao;
}

@riverpod
PreparationChecklistLocalDataSource preparationChecklistLocalDataSource(
  Ref ref,
) {
  return PreparationChecklistLocalDataSourceImpl(
    dao: ref.watch(preparationChecklistDaoProvider),
  );
}

@riverpod
PreparationChecklistRepository preparationChecklistRepository(Ref ref) {
  return PreparationChecklistRepositoryImpl(
    localDataSource: ref.watch(preparationChecklistLocalDataSourceProvider),
  );
}

@riverpod
Stream<List<PreparationChecklistItem>> preparationChecklistItems(Ref ref) {
  return ref.watch(preparationChecklistRepositoryProvider).watchItems();
}

@riverpod
Future<List<PreparationChecklistItem>> preparationChecklistItemsOnce(Ref ref) {
  return ref.watch(preparationChecklistRepositoryProvider).getItems();
}
