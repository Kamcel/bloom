import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/support/features/shared_experience/data/local/experience_submission_local_data_source.dart';
import 'package:bloom/features/support/features/shared_experience/data/local/shared_experience_local_data_source.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experience/data/repository/experience_submission_repository.dart';
import 'package:bloom/features/support/features/shared_experience/data/repository/experience_submission_repository_implementation.dart';
import 'package:bloom/features/support/features/shared_experience/data/repository/shared_experience_repository.dart';
import 'package:bloom/features/support/features/shared_experience/data/repository/shared_experience_repository_implementation.dart';
import 'package:bloom/features/support/features/shared_experience/remote/experience_submission_remote_data_source.dart';
import 'package:bloom/features/support/features/shared_experience/remote/shared_experience_remote_data_source.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'shared_experience_provider.g.dart';

@riverpod
ExperienceSubmissionLocalDataSource experienceSubmissionLocalDataSource(
  Ref ref,
) {
  final database = ref.watch(appDatabaseProvider);

  return ExperienceSubmissionLocalDataSourceImpl(
    database.experienceSubmissionDao,
  );
}

@riverpod
ExperienceSubmissionRepository experienceSubmissionRepository(Ref ref) {
  final localDataSource = ref.watch(
    experienceSubmissionLocalDataSourceProvider,
  );

  return ExperienceSubmissionRepositoryImplementation(
    localDataSource: localDataSource,
  );
}

@riverpod
SharedExperienceLocalDataSource sharedExperienceLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return SharedExperienceLocalDataSourceImpl(database.sharedExperienceDao);
}

@riverpod
SharedExperienceRepository sharedExperienceRepository(Ref ref) {
  final localDataSource = ref.watch(sharedExperienceLocalDataSourceProvider);

  return SharedExperienceRepositoryImplementation(
    localDataSource: localDataSource,
  );
}

/// Watches all locally saved submissions.
@riverpod
Stream<List<ExperienceSubmission>> experienceSubmissions(Ref ref) {
  final repository = ref.watch(experienceSubmissionRepositoryProvider);

  return repository.watchAllSubmissions();
}

/// Retrieves a submission by its ID.
@riverpod
Future<ExperienceSubmission?> experienceSubmission(Ref ref, String id) {
  final repository = ref.watch(experienceSubmissionRepositoryProvider);

  return repository.getSubmissionById(id);
}

/// Watches all approved experiences cached locally.
@riverpod
Stream<List<SharedExperience>> sharedExperiences(Ref ref) {
  final repository = ref.watch(sharedExperienceRepositoryProvider);

  return repository.watchAllExperiences();
}

/// Retrieves a specific shared experience.
@riverpod
Future<SharedExperience?> sharedExperience(Ref ref, String id) {
  final repository = ref.watch(sharedExperienceRepositoryProvider);

  return repository.getExperienceById(id);
}

/// Watches shared experiences belonging to a category.
@riverpod
Future<List<SharedExperience>> experiencesByCategory(
  Ref ref,
  ExperienceCategory category,
) {
  final repository = ref.watch(sharedExperienceRepositoryProvider);

  return repository.getExperiencesByCategory(category);
}

@riverpod
ExperienceSubmissionRemoteDataSource experienceSubmissionRemoteDataSource(
  Ref ref,
) {
  final client = ref.watch(supabaseClientProvider);

  return ExperienceSubmissionRemoteDataSourceImpl(client);
}

@riverpod
SharedExperienceRemoteDataSource sharedExperienceRemoteDataSource(Ref ref) {
  final client = ref.watch(supabaseClientProvider);

  return SharedExperienceRemoteDataSourceImpl(client);
}
