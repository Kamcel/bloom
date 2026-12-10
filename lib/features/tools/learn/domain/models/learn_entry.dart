import 'learn_content_type.dart';
import 'learn_guide_step.dart';

class LearnEntry {
  const LearnEntry({
    required this.id,
    required this.type,
    required this.title,
    required this.summary,
    required this.body,
    this.category,
    this.initial,
    this.relatedToolId,
    this.whenToUse,
    this.steps = const [],
    this.understandingResults,
    this.importantNote,
    this.relatedEntryIds = const [],
    this.searchKeywords = const [],
  });

  final String id;
  final LearnContentType type;
  final String title;
  final String summary;
  final String body;
  final String? category;
  final String? initial;
  final String? relatedToolId;
  final String? whenToUse;
  final List<LearnGuideStep> steps;
  final String? understandingResults;
  final String? importantNote;
  final List<String> relatedEntryIds;
  final List<String> searchKeywords;

  factory LearnEntry.fromJson(Map<String, dynamic> json) {
    final title = json['title'] as String;
    final stepsJson = (json['steps'] as List<dynamic>? ?? const []);
    return LearnEntry(
      id: json['id'] as String,
      type: LearnContentType.fromJson(json['type'] as String),
      title: title,
      summary: json['summary'] as String? ?? '',
      body: json['body'] as String? ?? '',
      category: json['category'] as String?,
      initial: (json['initial'] as String?)?.toUpperCase() ??
          (json['type'] == 'glossary' ? title[0].toUpperCase() : null),
      relatedToolId: json['related_tool_id'] as String?,
      whenToUse: json['when_to_use'] as String?,
      steps: stepsJson
          .map((item) => LearnGuideStep.fromJson(
                Map<String, dynamic>.from(item as Map),
              ))
          .toList(growable: false),
      understandingResults: json['understanding_results'] as String?,
      importantNote: json['important_note'] as String?,
      relatedEntryIds:
          List<String>.from(json['related_entry_ids'] as List? ?? const []),
      searchKeywords:
          List<String>.from(json['search_keywords'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.toJson(),
        'title': title,
        'summary': summary,
        'body': body,
        if (category != null) 'category': category,
        if (initial != null) 'initial': initial,
        if (relatedToolId != null) 'related_tool_id': relatedToolId,
        if (whenToUse != null) 'when_to_use': whenToUse,
        'steps': steps.map((step) => step.toJson()).toList(),
        if (understandingResults != null)
          'understanding_results': understandingResults,
        if (importantNote != null) 'important_note': importantNote,
        'related_entry_ids': relatedEntryIds,
        'search_keywords': searchKeywords,
      };
}
