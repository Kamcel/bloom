import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';

abstract class PregnancyWeekContentRepository {
  Future<List<PregnancyWeekData>> getPregnancyWeeks();
}
