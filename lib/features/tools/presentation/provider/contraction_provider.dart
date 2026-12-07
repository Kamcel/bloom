
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/support/features/contraction_tracker/data/local/contraction_local_data_source.dart';
import 'package:bloom/features/support/features/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/support/features/contraction_tracker/data/repository/contraction_repository.dart';
import 'package:bloom/features/support/features/contraction_tracker/data/repository/contraction_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'contraction_provider.g.dart';

/// Provides the local contraction data source.
@riverpod
ContractionLocalDataSource contractionLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return ContractionLocalDataSourceImpl(
    sessionDao: database.contractionSessionDao,
    contractionDao: database.contractionDao,
  );
}

/// Provides the contraction repository.
@riverpod
ContractionRepository contractionRepository(Ref ref) {
  final localDataSource = ref.watch(
    contractionLocalDataSourceProvider,
  );

  return ContractionRepositoryImpl(
    localDataSource: localDataSource,
  );
}

/// Retrieves the currently active contraction session.
@riverpod
Future<ContractionSession?> activeContractionSession(Ref ref) {
  final repository = ref.watch(contractionRepositoryProvider);

  return repository.getActiveSession();
}

/// Retrieves the completed contraction session history.
@riverpod
Future<List<ContractionSession>> contractionSessionHistory(Ref ref) {
  final repository = ref.watch(contractionRepositoryProvider);

  return repository.getSessionHistory();
}

/// Retrieves a contraction session by its ID.
@riverpod
Future<ContractionSession?> contractionSessionById(
  Ref ref,
  String id,
) {
  final repository = ref.watch(contractionRepositoryProvider);

  return repository.getSessionById(id);
}
