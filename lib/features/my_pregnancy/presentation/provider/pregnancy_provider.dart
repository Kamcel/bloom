import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source_impl.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository_implementation.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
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

  return PregnancyRepositoryImplementation(localDataSource: localDataSource);
}
