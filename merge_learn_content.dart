import 'dart:convert';
import 'dart:io';

void main() {
  const commit = '66433b3665ea6cae7fbf30003c816eb1c5986120';
  const path =
      'lib/features/tools/learn/data/contents/learn_content.json';

  final backup = File(
    'lib/features/tools/learn/data/contents/learn_content.backup.json',
  );

  if (!backup.existsSync()) {
    throw Exception('Backup not found. No changes made.');
  }

  final result = Process.runSync(
    'git',
    ['show', '$commit:$path'],
  );

  if (result.exitCode != 0) {
    throw Exception('Could not retrieve yesterday’s content.');
  }

  final oldData = jsonDecode(result.stdout as String);
  final currentData = jsonDecode(File(path).readAsStringSync());

  final oldEntries = oldData['entries'] as List;
  final currentEntries = currentData is List
      ? currentData
      : currentData['entries'] as List;

  final merged = <dynamic>[...oldEntries];
  final ids = <String>{
    for (final entry in oldEntries) entry['id'] as String,
  };

  for (final entry in currentEntries) {
    if (ids.add(entry['id'] as String)) {
      merged.add(entry);
    }
  }

  final output = {
    'version': 3,
    'entries': merged,
  };

  File(path).writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(output),
  );

  final guides = merged.where((e) => e['type'] == 'tool_guide').length;
  final glossary = merged.where((e) => e['type'] == 'glossary').length;

  print('Merge completed successfully.');
  print('Total entries: ${merged.length}');
  print('Tool guides: $guides');
  print('Glossary entries: $glossary');
}
