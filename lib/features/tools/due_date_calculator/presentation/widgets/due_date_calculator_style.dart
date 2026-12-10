import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';

/// UI text and icons for [DatingMethod].
///
/// The wording matches the onboarding page's `DatingMethodLabel` so the same
/// answer reads the same everywhere. Once that extension moves into core
/// (it's the only reason these labels exist twice), delete [uiLabel] and use it.
/// Named `ui*` so both extensions can be imported together without a clash.
extension DatingMethodUi on DatingMethod {
  String get uiLabel {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod => 'Last menstrual period',
      DatingMethod.conceptionDate => 'Conception date',
      DatingMethod.ivfTransfer => 'IVF transfer',
      DatingMethod.ultrasound => 'Ultrasound',
      DatingMethod.knownDueDate => 'I know my due date',
      DatingMethod.providerConfirmed => 'Confirmed by my healthcare provider',
      DatingMethod.unknown => 'I don\'t know',
    };
  }

  /// One calm line under the method picker.
  String get uiHint {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod =>
        'Count from the first day of your last period.',
      DatingMethod.conceptionDate =>
        'Use this if you know the day you conceived.',
      DatingMethod.ivfTransfer =>
        'We’ll use your transfer date and the age of the embryo.',
      DatingMethod.ultrasound =>
        'Use the date of your scan and the age it gave you.',
      DatingMethod.knownDueDate =>
        'Add a date you were given or worked out yourself.',
      DatingMethod.providerConfirmed =>
        'Use the due date your doctor or midwife gave you.',
      DatingMethod.unknown =>
        'That’s okay. You can add your dates whenever you’re ready.',
    };
  }

  /// Which date the method asks for.
  String get uiDateLabel {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod => 'First day of last menstrual period',
      DatingMethod.conceptionDate => 'Conception date',
      DatingMethod.ivfTransfer => 'Transfer date',
      DatingMethod.ultrasound => 'Scan date',
      DatingMethod.knownDueDate => 'Estimated due date',
      DatingMethod.providerConfirmed => 'Provider-confirmed due date',
      DatingMethod.unknown => '',
    };
  }

  /// Due-date methods pick a future date; every other method picks a past one.
  bool get uiIsDueDateMethod =>
      this == DatingMethod.knownDueDate ||
      this == DatingMethod.providerConfirmed;
}

extension DatingConfidenceUi on DatingConfidence {
  /// Same three labels as the onboarding result card.
  String get uiLabel {
    if (this == DatingConfidence.confirmed) return 'Provider confirmed';
    if (this == DatingConfidence.low) return 'Needs confirmation';
    return 'Estimated';
  }
}

/// "10 weeks, 4 days" (and "1 week, 1 day").
String formatGestationalAge(int weeks, int days) {
  final w = weeks == 1 ? '1 week' : '$weeks weeks';
  final d = days == 1 ? '1 day' : '$days days';
  return '$w, $d';
}

/// "in 24 days", "tomorrow", "today", "3 days ago"
String relativeDays(int days) {
  if (days == 0) return 'today';
  if (days == 1) return 'tomorrow';
  if (days == -1) return 'yesterday';
  return days > 0 ? 'in $days days' : '${-days} days ago';
}
