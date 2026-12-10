import 'package:bloom/features/tools/learn/domain/models/learn_content_type.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LearnEntry', () {
    test('parses a tool guide with structured steps', () {
      final json = {
        'id': 'birth-preparation-checklist',
        'type': 'tool_guide',
        'title': 'Birth Preparation Checklist',
        'summary': 'Prepare ahead.',
        'body': 'A planning aid.',
        'steps': [
          {'title': 'Open', 'description': 'Open the checklist.'},
        ],
      };

      final entry = LearnEntry.fromJson(json);

      expect(entry.type, LearnContentType.toolGuide);
      expect(entry.steps, hasLength(1));
      expect(entry.steps.first.title, 'Open');
    });

    test('parses glossary initial', () {
      final entry = LearnEntry.fromJson({
        'id': 'ultrasound',
        'type': 'glossary',
        'title': 'Ultrasound',
        'summary': 'A scan.',
        'body': 'Uses sound waves.',
        'initial': 'U',
      });

      expect(entry.type, LearnContentType.glossary);
      expect(entry.initial, 'U');
    });

    test('serializes content type values', () {
      expect(LearnContentType.toolGuide.toJson(), 'tool_guide');
      expect(LearnContentType.glossary.toJson(), 'glossary');
    });
  });
}
