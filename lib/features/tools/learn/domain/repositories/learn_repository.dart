import '../models/learn_content_type.dart';
import '../models/learn_entry.dart';

abstract interface class LearnRepository {
  Future<List<LearnEntry>> getAllEntries();

  Future<List<LearnEntry>> getEntriesByType(LearnContentType type);

  Future<LearnEntry?> getEntryById(String id);

  Future<List<LearnEntry>> search(String query);

  Future<List<LearnEntry>> getGlossaryEntriesByInitial(String initial);
}
