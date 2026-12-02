import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';

abstract class PregnancyWeekContentDataSource {
  Future<List<PregnancyWeekData>> getPregnancyWeeks();
}
