import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';

/// Storage boundary for My Pregnancy. No Drift types leak out of here.
abstract class PregnancyLocalDataSource {
  Future<PregnancyRecord?> getPregnancy();

  Stream<PregnancyRecord?> watchPregnancy();

  /// Copies the pregnancy answers from completed onboarding into the
  /// permanent record. Idempotent, and never overwrites an existing record.
  ///
  /// A record is created even when no due date was supplied (for example
  /// when the dating method is unknown); the due date can be added later.
  ///
  /// Returns the stored record. Returns null only when completed onboarding
  /// data is unavailable (onboarding not completed, or no saved answers) or
  /// cannot be loaded (unreadable saved data). Nothing is written then.
  ///
  /// Must run BEFORE onboarding progress is cleared.
  Future<PregnancyRecord?> initializeFromOnboarding();

  /// Replaces the stored record. Throws [StateError] if none exists yet.
  Future<void> updatePregnancy(PregnancyRecord record);
}
