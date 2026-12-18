import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/l10n/app_localizations.dart';

extension DatingMethodUi on DatingMethod {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod => l10n.dueDateMethodLmp,
      DatingMethod.conceptionDate => l10n.dueDateMethodConception,
      DatingMethod.ivfTransfer => l10n.dueDateMethodIvf,
      DatingMethod.ultrasound => l10n.dueDateMethodUltrasound,
      DatingMethod.knownDueDate => l10n.dueDateMethodKnown,
      DatingMethod.providerConfirmed => l10n.dueDateMethodConfirmed,
      DatingMethod.unknown => l10n.dueDateMethodUnknown,
    };
  }

  String localizedHint(AppLocalizations l10n) {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod => l10n.dueDateHintLmp,
      DatingMethod.conceptionDate => l10n.dueDateHintConception,
      DatingMethod.ivfTransfer => l10n.dueDateHintIvf,
      DatingMethod.ultrasound => l10n.dueDateHintUltrasound,
      DatingMethod.knownDueDate => l10n.dueDateHintKnown,
      DatingMethod.providerConfirmed => l10n.dueDateHintConfirmed,
      DatingMethod.unknown => l10n.dueDateHintUnknown,
    };
  }

  String localizedDateLabel(AppLocalizations l10n) {
    return switch (this) {
      DatingMethod.lastMenstrualPeriod => l10n.dueDateLabelLmp,
      DatingMethod.conceptionDate => l10n.dueDateLabelConception,
      DatingMethod.ivfTransfer => l10n.dueDateLabelTransfer,
      DatingMethod.ultrasound => l10n.dueDateLabelScan,
      DatingMethod.knownDueDate => l10n.dueDateLabelEstimated,
      DatingMethod.providerConfirmed => l10n.dueDateLabelConfirmed,
      DatingMethod.unknown => '',
    };
  }

  bool get uiIsDueDateMethod =>
      this == DatingMethod.knownDueDate ||
      this == DatingMethod.providerConfirmed;
}

extension DatingConfidenceUi on DatingConfidence {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      DatingConfidence.confirmed => l10n.dueDateConfidenceConfirmed,
      DatingConfidence.low => l10n.dueDateConfidenceLow,
      _ => l10n.dueDateConfidenceEstimated,
    };
  }
}

String formatGestationalAge(AppLocalizations l10n, int weeks, int days) {
  return l10n.dueDateGestationalAge(weeks, days);
}

String relativeDays(AppLocalizations l10n, int days) {
  if (days == 0) return l10n.dueDateToday;
  if (days == 1) return l10n.dueDateTomorrow;
  if (days == -1) return l10n.dueDateYesterday;

  return days > 0 ? l10n.dueDateInDays(days) : l10n.dueDateDaysAgo(-days);
}
