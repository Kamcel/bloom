import 'package:bloom/features/tools/safety_circle/data/locals/safety_circle_local_data_source.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';

import 'safety_circle_repository.dart';

class SafetyCircleRepositoryImpl implements SafetyCircleRepository {
  const SafetyCircleRepositoryImpl({
    required SafetyCircleLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final SafetyCircleLocalDataSource _localDataSource;

  @override
  Future<SafetyCircleContact?> getById(String id) =>
      _localDataSource.getById(id);

  @override
  Future<SafetyCircleContact?> getBySlot(SafetyCircleSlot slot) =>
      _localDataSource.getBySlot(slot);

  @override
  Future<List<SafetyCircleContact>> getAll({bool includeHidden = true}) =>
      _localDataSource.getAll(includeHidden: includeHidden);

  @override
  Stream<List<SafetyCircleContact>> watchAll({bool includeHidden = true}) =>
      _localDataSource.watchAll(includeHidden: includeHidden);

  @override
  Future<void> save(SafetyCircleContact contact) =>
      _localDataSource.save(contact);

  @override
  Future<bool> update(SafetyCircleContact contact) =>
      _localDataSource.update(contact);

  @override
  Future<bool> setHidden({required String id, required bool isHidden}) =>
      _localDataSource.setHidden(id: id, isHidden: isHidden);

  @override
  Future<bool> remove(String id) => _localDataSource.remove(id);

  @override
  Future<bool> removeSlot(SafetyCircleSlot slot) =>
      _localDataSource.removeSlot(slot);
}
