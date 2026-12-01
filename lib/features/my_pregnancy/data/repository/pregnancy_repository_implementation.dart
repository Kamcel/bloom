import 'package:bloom/features/my_pregnancy/data/local/pregnancy_local_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';

class PregnancyRepositoryImplementation implements PregnancyRepository {
  const PregnancyRepositoryImplementation({
    required PregnancyLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final PregnancyLocalDataSource _localDataSource;

  @override
  Future<PregnancyRecord?> getPregnancy() {
    return _localDataSource.getPregnancy();
  }

  @override
  Stream<PregnancyRecord?> watchPregnancy() {
    return _localDataSource.watchPregnancy();
  }

  @override
  Future<PregnancyRecord?> initializeFromOnboarding() {
    return _localDataSource.initializeFromOnboarding();
  }

  @override
  Future<void> updatePregnancy(PregnancyRecord record) {
    return _localDataSource.updatePregnancy(record);
  }
}
