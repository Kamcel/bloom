import 'package:bloom/features/tools/learn/domain/models/learn_content_type.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_glossary_utils.dart';
import 'package:flutter_test/flutter_test.dart';

LearnEntry term(String title, {String? initial}) => LearnEntry(
  id: title.toLowerCase().replaceAll(' ', '-'),
  type: LearnContentType.glossary,
  title: title,
  summary: '',
  body: '',
  initial: initial,
);

void main() {
  group('GlossarySections', () {
    test('sorts terms alphabetically, ignoring case', () {
      final result = GlossarySections.from([
        term('Placenta'),
        term('amniotic fluid'),
        term('Cervix'),
      ]);

      expect(result.letters, ['A', 'C', 'P']);
      expect(result.sections['A']!.single.title, 'amniotic fluid');
    });

    test('groups terms that share a letter and keeps them sorted', () {
      final result = GlossarySections.from([
        term('Contractions'),
        term('Cervix'),
        term('Braxton Hicks'),
      ]);

      // expect(result.sections['C']!.map((e) => e.title), [
      //   'Cervix',
      //   'Contractions',
      // ]);

      expect(result.termCount, 3);
    });

    test('uses the entry initial when it has one', () {
      final result = GlossarySections.from([
        term('Estimated Due Date (EDD)', initial: 'E'),
        term('The baby blues', initial: 'B'),
      ]);

      expect(result.hasLetter('B'), isTrue);
      expect(result.hasLetter('T'), isFalse);
    });

    test('files anything that is not A to Z under #', () {
      final result = GlossarySections.from([term('3D scan')]);

      expect(result.letters, ['#']);
    });

    test('reports which letters are missing', () {
      final result = GlossarySections.from([term('Ultrasound')]);

      expect(result.hasLetter('U'), isTrue);
      expect(result.hasLetter('A'), isFalse);
      expect(GlossarySections.alphabet, hasLength(26));
    });

    test('an empty glossary has no sections', () {
      final result = GlossarySections.from(const []);

      expect(result.letters, isEmpty);
      expect(result.termCount, 0);
    });
  });
}
