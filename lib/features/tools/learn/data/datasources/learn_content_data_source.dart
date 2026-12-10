import '../../domain/models/learn_entry.dart';

abstract interface class LearnContentDataSource {
  Future<List<LearnEntry>> getAllEntries();
}
