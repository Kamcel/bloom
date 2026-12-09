import 'package:bloom/core/database/data/daos/tools/safety_circle_dao.dart';
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/tools/safety_circle/data/locals/safety_circle_local_data_source.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/data/repository/safety_circle_repository.dart';
import 'package:bloom/features/tools/safety_circle/data/repository/safety_circle_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'safety_circle_provider.g.dart';

@riverpod
SafetyCircleDao safetyCircleDao(Ref ref) {
  return ref.watch(appDatabaseProvider).safetyCircleDao;
}

@riverpod
SafetyCircleLocalDataSource safetyCircleLocalDataSource(Ref ref) {
  return SafetyCircleLocalDataSourceImpl(
    dao: ref.watch(safetyCircleDaoProvider),
  );
}

@riverpod
SafetyCircleRepository safetyCircleRepository(Ref ref) {
  return SafetyCircleRepositoryImpl(
    localDataSource: ref.watch(safetyCircleLocalDataSourceProvider),
  );
}

/// Watches all five slots, including hidden entries by default.
@riverpod
Stream<List<SafetyCircleContact>> safetyCircleContacts(
  Ref ref, {
  bool includeHidden = true,
}) {
  return ref
      .watch(safetyCircleRepositoryProvider)
      .watchAll(includeHidden: includeHidden);
}

@riverpod
Future<SafetyCircleContact?> safetyCircleContactById(Ref ref, String id) {
  return ref.watch(safetyCircleRepositoryProvider).getById(id);
}

@riverpod
Future<SafetyCircleContact?> safetyCircleContactBySlot(
  Ref ref,
  SafetyCircleSlot slot,
) {
  return ref.watch(safetyCircleRepositoryProvider).getBySlot(slot);
}
