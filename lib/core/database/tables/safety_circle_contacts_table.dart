import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:drift/drift.dart';

/// One row per Safety Circle slot. A unique slot index prevents duplicates.
@DataClassName('SafetyCircleContactsTableData')
@TableIndex(name: 'safety_circle_slot_unique', columns: {#slot}, unique: true)
class SafetyCircleContactsTable extends Table {
  TextColumn get id => text()();
  TextColumn get slot => textEnum<SafetyCircleSlot>()();
  TextColumn get name => text()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get town => text().nullable()();
  TextColumn get lga => text().nullable()();
  BoolColumn get isOpen24Hours =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isHidden => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
