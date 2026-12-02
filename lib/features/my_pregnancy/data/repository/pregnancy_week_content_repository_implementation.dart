import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_week_content_repository.dart';

class PregnancyWeekContentRepositoryImplementation
    implements PregnancyWeekContentRepository {
  final PregnancyWeekContentDataSource dataSource;

  PregnancyWeekContentRepositoryImplementation({required this.dataSource});

  @override
  Future<List<PregnancyWeekData>> getPregnancyWeeks() {
    return dataSource.getPregnancyWeeks();
  }
}
