import '../../domain/models/learn_content_type.dart';
import '../../domain/models/learn_entry.dart';
import '../../domain/repositories/learn_repository.dart';
import '../datasources/learn_content_data_source.dart';

class LearnRepositoryImpl implements LearnRepository {
  LearnRepositoryImpl(this._dataSource);

  final LearnContentDataSource _dataSource;

  Future<List<LearnEntry>> _entries() => _dataSource.getAllEntries();

  @override
  Future<List<LearnEntry>> getAllEntries() => _entries();

  @override
  Future<List<LearnEntry>> getEntriesByType(LearnContentType type) async {
    final entries = await _entries();
    return entries.where((entry) => entry.type == type).toList(growable: false);
  }

  @override
  Future<LearnEntry?> getEntryById(String id) async {
    final entries = await _entries();
    for (final entry in entries) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  @override
  Future<List<LearnEntry>> search(String query) async {
    final normalized = query.trim().toLowerCase();
    final entries = await _entries();
    if (normalized.isEmpty) return entries;

    return entries.where((entry) {
      final searchable = [
        entry.title,
        entry.summary,
        entry.body,
        entry.category ?? '',
        ...entry.searchKeywords,
        ...entry.steps.map((step) => '${step.title} ${step.description}'),
      ].join(' ').toLowerCase();
      return searchable.contains(normalized);
    }).toList(growable: false);
  }

  @override
  Future<List<LearnEntry>> getGlossaryEntriesByInitial(String initial) async {
    final normalized = initial.trim().toUpperCase();
    final entries = await getEntriesByType(LearnContentType.glossary);
    return entries
        .where((entry) => entry.initial == normalized)
        .toList(growable: false);
  }
}
