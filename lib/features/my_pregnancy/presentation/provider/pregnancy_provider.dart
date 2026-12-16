import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source_implementation.dart';
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source_implementation.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source_impl.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_exercise_repository.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_exercise_repository_implementation.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository_implementation.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_week_content_repository.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_week_content_repository_implementation.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pregnancy_provider.g.dart';

@riverpod
PregnancyLocalDataSource pregnancyLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);
  final onboardingStorage = ref.watch(onboardingStorageProvider);

  return PregnancyLocalDataSourceImpl(
    pregnancyDao: database.pregnancyDao,
    onboardingStorage: onboardingStorage,
  );
}

@riverpod
PregnancyRepository pregnancyRepository(Ref ref) {
  final localDataSource = ref.watch(pregnancyLocalDataSourceProvider);

  return PregnancyRepositoryImplementation(
    localDataSource: localDataSource,
  );
}

@riverpod
PregnancyWeekContentDataSource pregnancyWeekContentDataSource(Ref ref) {
  final language =
      ref.watch(appLanguageControllerProvider).value ?? AppLanguage.english;

  return PregnancyWeekContentDataSourceImplementation(
    localeCode: language.code,
  );
}

@riverpod
PregnancyWeekContentRepository pregnancyWeekContentRepository(Ref ref) {
  final dataSource = ref.watch(pregnancyWeekContentDataSourceProvider);

  return PregnancyWeekContentRepositoryImplementation(
    dataSource: dataSource,
  );
}

final pregnancyExerciseDataSourceProvider =
    Provider<PregnancyExerciseDataSource>((ref) {
      final language =
          ref.watch(appLanguageControllerProvider).value ??
          AppLanguage.english;

      return PregnancyExerciseDataSourceImplementation(
        localeCode: language.code,
      );
    });

final pregnancyExerciseRepositoryProvider =
    Provider<PregnancyExerciseRepository>((ref) {
      final dataSource = ref.watch(pregnancyExerciseDataSourceProvider);

      return PregnancyExerciseRepositoryImplementation(
        dataSource: dataSource,
      );
    });

final pregnancyExerciseContentProvider =
    FutureProvider<List<PregnancyExercise>>((ref) async {
      final repository = ref.watch(pregnancyExerciseRepositoryProvider);

      return repository.getExercises();
    });