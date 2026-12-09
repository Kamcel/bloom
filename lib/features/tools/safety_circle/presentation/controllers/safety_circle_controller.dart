import 'dart:async';

import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'safety_circle_controller.g.dart';

@riverpod
class SafetyCircleController extends _$SafetyCircleController {
  @override
  FutureOr<void> build() {}

  Future<void> saveContact(SafetyCircleContact contact) {
    debugPrint(
      '[SafetyCircleCtrl] saveContact id=${contact.id} slot=${contact.slot}',
    );
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      await repository.save(contact);
      _invalidateQueries(contact);
    });
  }

  Future<bool> updateContact(SafetyCircleContact contact) {
    debugPrint(
      '[SafetyCircleCtrl] updateContact id=${contact.id} slot=${contact.slot}',
    );
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      final updated = await repository.update(contact);
      _invalidateQueries(contact);
      return updated;
    });
  }

  Future<bool> hideContact({
    required String id,
    required SafetyCircleSlot slot,
  }) {
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      final updated = await repository.setHidden(id: id, isHidden: true);
      _invalidateQueriesForSlot(slot, id);
      return updated;
    });
  }

  Future<bool> unhideContact({
    required String id,
    required SafetyCircleSlot slot,
  }) {
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      final updated = await repository.setHidden(id: id, isHidden: false);
      _invalidateQueriesForSlot(slot, id);
      return updated;
    });
  }

  Future<bool> removeContact({
    required String id,
    required SafetyCircleSlot slot,
  }) {
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      final removed = await repository.remove(id);
      _invalidateQueriesForSlot(slot, id);
      return removed;
    });
  }

  Future<bool> removeSlot(SafetyCircleSlot slot) {
    return _execute(() async {
      final repository = ref.read(safetyCircleRepositoryProvider);
      final removed = await repository.removeSlot(slot);
      ref.invalidate(safetyCircleContactBySlotProvider(slot));
      ref.invalidate(safetyCircleContactsProvider());
      ref.invalidate(safetyCircleContactsProvider(includeHidden: false));
      return removed;
    });
  }

  Future<T> _execute<T>(Future<T> Function() operation) async {
    state = const AsyncLoading();
    try {
      final result = await operation();
      state = const AsyncData(null);
      return result;
    } catch (error, stackTrace) {
      debugPrint('[SafetyCircleCtrl] _execute error=$error\n$stackTrace');
      state = AsyncError(error, stackTrace);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  void _invalidateQueries(SafetyCircleContact contact) {
    ref.invalidate(safetyCircleContactsProvider());
    ref.invalidate(safetyCircleContactsProvider(includeHidden: false));
    ref.invalidate(safetyCircleContactByIdProvider(contact.id));
    ref.invalidate(safetyCircleContactBySlotProvider(contact.slot));
  }

  void _invalidateQueriesForSlot(SafetyCircleSlot slot, String id) {
    ref.invalidate(safetyCircleContactsProvider());
    ref.invalidate(safetyCircleContactsProvider(includeHidden: false));
    ref.invalidate(safetyCircleContactByIdProvider(id));
    ref.invalidate(safetyCircleContactBySlotProvider(slot));
  }
}
