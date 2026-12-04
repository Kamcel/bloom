import 'dart:async';

import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/presentation/providers/journal_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'journal_controller.g.dart';

@riverpod
class JournalController extends _$JournalController {
  @override
  FutureOr<void> build() {}

  Future<void> createEntry(JournalEntry entry) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(journalRepositoryProvider);
      await repository.createEntry(entry);
    });
  }

  Future<bool> updateEntry(JournalEntry entry) async {
    var updated = false;

    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(journalRepositoryProvider);
      updated = await repository.updateEntry(entry);
    });

    return updated;
  }

  Future<bool> deleteEntry(String id) async {
    var deleted = false;

    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(journalRepositoryProvider);
      deleted = await repository.deleteEntry(id);
    });

    return deleted;
  }
}