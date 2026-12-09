import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';

abstract interface class SafetyCircleRepository {
  Future<SafetyCircleContact?> getById(String id);
  Future<SafetyCircleContact?> getBySlot(SafetyCircleSlot slot);
  Future<List<SafetyCircleContact>> getAll({bool includeHidden = true});
  Stream<List<SafetyCircleContact>> watchAll({bool includeHidden = true});
  Future<void> save(SafetyCircleContact contact);
  Future<bool> update(SafetyCircleContact contact);
  Future<bool> setHidden({required String id, required bool isHidden});
  Future<bool> remove(String id);
  Future<bool> removeSlot(SafetyCircleSlot slot);
}
