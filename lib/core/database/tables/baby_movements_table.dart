import 'package:drift/drift.dart';

import 'movement_sessions_table.dart';

class BabyMovementsTable extends Table {
  TextColumn get id => text()();

  TextColumn get sessionId => text().references(
    MovementSessionsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();

  DateTimeColumn get recordedAt => dateTime()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
