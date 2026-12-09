import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/tools/safety_circle_dao.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';

import 'package:drift/drift.dart';

abstract interface class SafetyCircleLocalDataSource {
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

class SafetyCircleLocalDataSourceImpl implements SafetyCircleLocalDataSource {
  const SafetyCircleLocalDataSourceImpl({required SafetyCircleDao dao})
    : _dao = dao;

  final SafetyCircleDao _dao;

  @override
  Future<SafetyCircleContact?> getById(String id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toModel(row);
  }

  @override
  Future<SafetyCircleContact?> getBySlot(SafetyCircleSlot slot) async {
    final row = await _dao.getBySlot(slot);
    return row == null ? null : _toModel(row);
  }

  @override
  Future<List<SafetyCircleContact>> getAll({bool includeHidden = true}) async {
    final rows = await _dao.getAll(includeHidden: includeHidden);
    return _toSortedModels(rows);
  }

  @override
  Stream<List<SafetyCircleContact>> watchAll({bool includeHidden = true}) {
    return _dao.watchAll(includeHidden: includeHidden).map(_toSortedModels);
  }

  @override
  Future<void> save(SafetyCircleContact contact) {
    return _dao.upsert(_toCompanion(contact));
  }

  @override
  Future<bool> update(SafetyCircleContact contact) {
    return _dao.updateContact(id: contact.id, contact: _toCompanion(contact));
  }

  @override
  Future<bool> setHidden({required String id, required bool isHidden}) {
    return _dao.setHidden(id: id, isHidden: isHidden);
  }

  @override
  Future<bool> remove(String id) => _dao.deleteById(id);

  @override
  Future<bool> removeSlot(SafetyCircleSlot slot) => _dao.deleteBySlot(slot);

  /// Partner, GP, hospital, friend, trusted person: the enum's order.
  List<SafetyCircleContact> _toSortedModels(
    List<SafetyCircleContactsTableData> rows,
  ) {
    return (rows.map(_toModel).toList()
          ..sort((a, b) => a.slot.index.compareTo(b.slot.index)))
        .toList(growable: false);
  }

  SafetyCircleContact _toModel(SafetyCircleContactsTableData row) {
    return SafetyCircleContact(
      id: row.id,
      slot: row.slot,
      name: row.name,
      phoneNumber: row.phoneNumber,
      address: row.address,
      town: row.town,
      lga: row.lga,
      isOpen24Hours: row.isOpen24Hours,
      isHidden: row.isHidden,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  SafetyCircleContactsTableCompanion _toCompanion(SafetyCircleContact contact) {
    return SafetyCircleContactsTableCompanion(
      id: Value(contact.id),
      slot: Value(contact.slot),
      name: Value(contact.name),
      phoneNumber: Value(contact.phoneNumber),
      address: Value(contact.address),
      town: Value(contact.town),
      lga: Value(contact.lga),
      isOpen24Hours: Value(contact.isOpen24Hours),
      isHidden: Value(contact.isHidden),
      createdAt: Value(contact.createdAt),
      updatedAt: Value(contact.updatedAt),
    );
  }
}
