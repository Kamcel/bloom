import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';

/// Storage boundary for My Pregnancy. No Drift types leak out of here.
abstract class PregnancyLocalDataSource {
  Future<PregnancyRecord?> getPregnancy();

  Stream<PregnancyRecord?> watchPregnancy();

  /// Copies the pregnancy answers from completed onboarding into the
  /// permanent record. Idempotent, and never overwrites an existing record.
  /// Returns the stored record, or null if completed onboarding.
  /// data is unavailable
  /// Must run BEFORE onboarding progress is cleared.
  Future<PregnancyRecord?> initializeFromOnboarding();

  /// Replaces the stored record. Throws [StateError] if none exists yet.
  Future<void> updatePregnancy(PregnancyRecord record);
}
