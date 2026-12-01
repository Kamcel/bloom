import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';

abstract class PregnancyRepository {
  Future<PregnancyRecord?> getPregnancy();
  Stream<PregnancyRecord?> watchPregnancy();
  Future<PregnancyRecord?> initializeFromOnboarding();
  Future<void> updatePregnancy(PregnancyRecord record);
}
