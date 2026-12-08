
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/tools/phr/data/local/phr_local_data_source.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:bloom/features/tools/phr/data/repository/phr_repository.dart';
import 'package:bloom/features/tools/phr/data/repository/phr_repository_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'phr_provider.g.dart';

/// Provides the local PHR data source.
@riverpod
PhrLocalDataSource phrLocalDataSource(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return PhrLocalDataSourceImpl(
    recordDao: database.phrRecordDao,
  );
}

/// Provides the PHR repository.
@riverpod
PhrRepository phrRepository(Ref ref) {
  final localDataSource = ref.watch(phrLocalDataSourceProvider);

  return PhrRepositoryImpl(
    localDataSource: localDataSource,
  );
}

/// Watches all health records.
@riverpod
Stream<List<PhrRecord>> phrRecords(Ref ref) {
  final repository = ref.watch(phrRepositoryProvider);

  return repository.watchAllRecords();
}

/// Retrieves a health record by ID.
@riverpod
Future<PhrRecord?> phrRecordById(Ref ref, String id) {
  final repository = ref.watch(phrRepositoryProvider);

  return repository.getRecordById(id);
}

/// Watches records belonging to a specific category.
@riverpod
Stream<List<PhrRecord>> phrRecordsByCategory(
  Ref ref,
  PhrRecordCategory category,
) {
  final repository = ref.watch(phrRepositoryProvider);

  return repository.watchRecordsByCategory(category);
}
