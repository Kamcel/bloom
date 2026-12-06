import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/support/features/calm_space/data/local/calm_session_local_data_source.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice_catalog.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/data/repository/calm_session_repository.dart';
import 'package:bloom/features/support/features/calm_space/data/repository/calm_session_repository_implementation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'calm_space_provider.g.dart';

/// Provides the static Calm Space practice catalogue.
@riverpod
List<CalmPractice> calmPractices(Ref ref) {
  return CalmPracticeCatalog.practices;
}

/// Retrieves a practice by its ID.
@riverpod
CalmPractice? calmPracticeById(Ref ref, CalmPracticeId id) {
  final practices = ref.watch(calmPracticesProvider);

  for (final practice in practices) {
    if (practice.id == id) {
      return practice;
    }
  }

  return null;
}

/// Provides the local Calm Space session data source.
@riverpod
CalmSessionLocalDataSource calmSessionLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return CalmSessionLocalDataSourceImpl(database.calmSessionDao);
}

/// Provides the Calm Space session repository.
@riverpod
CalmSessionRepository calmSessionRepository(Ref ref) {
  final localDataSource = ref.watch(calmSessionLocalDataSourceProvider);

  return CalmSessionRepositoryImplementation(localDataSource: localDataSource);
}

/// Watches the mother's completed Calm Space session history.
@riverpod
Stream<List<CalmSession>> calmSessionHistory(Ref ref) {
  final repository = ref.watch(calmSessionRepositoryProvider);

  return repository.watchSessionHistory();
}

/// Retrieves a completed session by its ID.
@riverpod
Future<CalmSession?> calmSessionById(Ref ref, String id) {
  final repository = ref.watch(calmSessionRepositoryProvider);

  return repository.getSessionById(id);
}

/// Retrieves completed sessions for a particular practice.
@riverpod
Future<List<CalmSession>> calmSessionsByPractice(
  Ref ref,
  CalmPracticeId practiceId,
) {
  final repository = ref.watch(calmSessionRepositoryProvider);

  return repository.getSessionsByPractice(practiceId);
}
