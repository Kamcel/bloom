import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class ToolEntry {
  const ToolEntry({
    required this.id,
    required this.initials,
    required this.accent,
  });

  final String id;
  final String initials;
  final LearnAccent accent;

  String localizedTitle(AppLocalizations l10n) {
    return switch (id) {
      'care-circle' => l10n.toolCareCircleTitle,
      'growth-tracker' => l10n.toolGrowthTrackerTitle,
      'personal-health-record' => l10n.toolHealthRecordsTitle,
      'care-library' => l10n.toolCareLibraryTitle,
      'contraction-tracker' => l10n.toolContractionTrackerTitle,
      'baby-movement-tracker' => l10n.toolMovementTrackerTitle,
      'birth-preparation-checklist' => l10n.toolBirthChecklistTitle,
      'due-date-calculator' => l10n.toolDueDateTitle,
      _ => id,
    };
  }

  String localizedDescription(AppLocalizations l10n) {
    return switch (id) {
      'care-circle' => l10n.toolCareCircleDescription,
      'growth-tracker' => l10n.toolGrowthTrackerDescription,
      'personal-health-record' => l10n.toolHealthRecordsDescription,
      'care-library' => l10n.toolCareLibraryDescription,
      'contraction-tracker' => l10n.toolContractionTrackerDescription,
      'baby-movement-tracker' => l10n.toolMovementTrackerDescription,
      'birth-preparation-checklist' => l10n.toolBirthChecklistDescription,
      'due-date-calculator' => l10n.toolDueDateDescription,
      _ => '',
    };
  }
}

const List<ToolEntry> toolCatalog = [
  ToolEntry(id: 'care-circle', initials: 'CC', accent: LearnAccent.rose),
  ToolEntry(id: 'growth-tracker', initials: 'GT', accent: LearnAccent.lavender),
  ToolEntry(
    id: 'personal-health-record',
    initials: 'PHR',
    accent: LearnAccent.deep,
  ),
  ToolEntry(id: 'care-library', initials: 'CL', accent: LearnAccent.green),
  ToolEntry(
    id: 'contraction-tracker',
    initials: 'CT',
    accent: LearnAccent.secondary,
  ),
  ToolEntry(
    id: 'baby-movement-tracker',
    initials: 'BM',
    accent: LearnAccent.deep,
  ),
  ToolEntry(
    id: 'birth-preparation-checklist',
    initials: 'BP',
    accent: LearnAccent.rose,
  ),
  ToolEntry(
    id: 'due-date-calculator',
    initials: 'DD',
    accent: LearnAccent.lavender,
  ),
];
