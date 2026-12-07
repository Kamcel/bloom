import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/local/baby_movement_local_data_source.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session.dart';

import 'package:bloom/features/tools/baby_movement_tracker/data/repository/baby_movement_repository.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/repository/baby_movement_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'baby_movement_provider.g.dart';

/// Provides the local Baby Movement data source.
@riverpod
BabyMovementLocalDataSource babyMovementLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return BabyMovementLocalDataSourceImpl(
    sessionDao: database.movementSessionDao,
    movementDao: database.babyMovementDao,
  );
}

/// Provides the Baby Movement repository.
@riverpod
BabyMovementRepository babyMovementRepository(Ref ref) {
  final localDataSource = ref.watch(babyMovementLocalDataSourceProvider);

  return BabyMovementRepositoryImpl(localDataSource: localDataSource);
}

/// Watches the currently active movement session.
@riverpod
Stream<MovementSession?> activeBabyMovementSession(Ref ref) {
  final repository = ref.watch(babyMovementRepositoryProvider);

  return repository.watchActiveSession();
}

/// Watches completed movement session history.
@riverpod
Stream<List<MovementSession>> babyMovementSessionHistory(Ref ref) {
  final repository = ref.watch(babyMovementRepositoryProvider);

  return repository.watchSessionHistory();
}

/// Watches a particular movement session.
@riverpod
Stream<MovementSession?> babyMovementSessionById(Ref ref, String id) {
  final repository = ref.watch(babyMovementRepositoryProvider);

  return repository.watchSessionById(id);
}
