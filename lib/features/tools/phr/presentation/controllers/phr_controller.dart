
import 'dart:async';

import 'package:bloom/features/tools/phr/data/models/phr_attachment.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record.dart';
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'phr_controller.g.dart';

@riverpod
class PhrController extends _$PhrController {
  @override
  FutureOr<void> build() {}

  // --------------------------------------------------
  // RECORD OPERATIONS
  // --------------------------------------------------

  /// Creates a new health record.
  Future<void> createRecord(PhrRecord record) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      await repository.createRecord(record);

      _invalidateRecords();
    });
  }

  /// Updates an existing health record.
  Future<bool> updateRecord(PhrRecord record) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      final updated = await repository.updateRecord(record);

      _invalidateRecords();
      _invalidateRecord(record.id);

      return updated;
    });
  }

  /// Deletes a health record.
  Future<bool> deleteRecord(String id) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      final deleted = await repository.deleteRecord(id);

      _invalidateRecords();
      _invalidateRecord(id);

      return deleted;
    });
  }

  // --------------------------------------------------
  // ATTACHMENT OPERATIONS
  // --------------------------------------------------

  /// Adds an attachment to an existing record.
  Future<void> addAttachment(PhrAttachment attachment) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      await repository.addAttachment(attachment);

      _invalidateRecords();
      _invalidateRecord(attachment.recordId);
    });
  }

  /// Updates attachment metadata.
  Future<bool> updateAttachment(PhrAttachment attachment) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      final updated = await repository.updateAttachment(attachment);

      _invalidateRecords();
      _invalidateRecord(attachment.recordId);

      return updated;
    });
  }

  /// Deletes an attachment from a record.
  Future<bool> deleteAttachment({
    required String attachmentId,
    required String recordId,
  }) {
    return _execute(() async {
      final repository = ref.read(phrRepositoryProvider);

      final deleted = await repository.deleteAttachment(attachmentId);

      _invalidateRecords();
      _invalidateRecord(recordId);

      return deleted;
    });
  }

  // --------------------------------------------------
  // PRIVATE HELPERS
  // --------------------------------------------------

  /// Executes an operation and exposes its loading/error state.
  Future<T> _execute<T>(Future<T> Function() operation) async {
    state = const AsyncLoading();

    try {
      final result = await operation();

      state = const AsyncData(null);

      return result;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  /// Refreshes all record queries.
  void _invalidateRecords() {
    ref.invalidate(phrRecordsProvider);

    for (final category in PhrRecordCategory.values) {
      ref.invalidate(phrRecordsByCategoryProvider(category));
    }
  }

  /// Refreshes a specific record query.
  void _invalidateRecord(String id) {
    ref.invalidate(phrRecordByIdProvider(id));
  }
}
