import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';

/// One card on the Tools screen.
class ToolEntry {
  const ToolEntry({
    required this.id,
    required this.title,
    required this.tagline,
    required this.initials,
    required this.accent,
  });

  /// Same ids as `related_tool_id` in the Learn content and the keys of
  /// `learnToolRoutes`, so one id finds the screen, the guide and the status.
  final String id;
  final String title;
  final String tagline;

  /// Two letters for the round badge.
  final String initials;
  final LearnAccent accent;
}

/// The Tools screen, in order.
const List<ToolEntry> toolCatalog = [
  ToolEntry(
    id: 'care-circle',
    title: 'Care Circle',
    tagline: 'People and places to turn to',
    initials: 'CC',
    accent: LearnAccent.rose,
  ),
  ToolEntry(
    id: 'growth-tracker',
    title: 'Growth Tracker',
    tagline: 'Follow your baby’s development',
    initials: 'GT',
    accent: LearnAccent.lavender,
  ),
  ToolEntry(
    id: 'personal-health-record',
    title: 'Personal Health Records',
    tagline: 'Keep your pregnancy medical documents organised',
    initials: 'PHR',
    accent: LearnAccent.deep,
  ),
  ToolEntry(
    id: 'care-library',
    title: 'Care Library',
    tagline: 'Pregnancy articles to explore',
    initials: 'CL',
    accent: LearnAccent.green,
  ),
  ToolEntry(
    id: 'contraction-tracker',
    title: 'Contraction Tracker',
    tagline: 'Time and record contractions',
    initials: 'CT',
    accent: LearnAccent.secondary,
  ),
  ToolEntry(
    id: 'baby-movement-tracker',
    title: 'Baby Movement Tracker',
    tagline: 'Keep a note of kicks and moves',
    initials: 'BM',
    accent: LearnAccent.deep,
  ),
  ToolEntry(
    id: 'birth-preparation-checklist',
    title: 'Birth Preparation Checklist',
    tagline: 'Get organised for the big day',
    initials: 'BP',
    accent: LearnAccent.rose,
  ),
  ToolEntry(
    id: 'due-date-calculator',
    title: 'Due Date Calculator',
    tagline: 'Estimate your due date',
    initials: 'DD',
    accent: LearnAccent.lavender,
  ),
];
