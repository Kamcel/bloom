import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session_status.dart';

import 'package:drift/drift.dart';

class MovementSessionsTable extends Table {
  TextColumn get id => text()();

  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get endedAt => dateTime().nullable()();

  TextColumn get status => textEnum<MovementSessionStatus>()();

  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
