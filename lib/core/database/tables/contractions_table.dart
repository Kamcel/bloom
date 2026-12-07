
import 'package:drift/drift.dart';

import 'contraction_sessions_table.dart';

import 'package:bloom/features/support/features/contraction_tracker/data/models/contraction_intensity.dart';

class ContractionsTable extends Table {
  TextColumn get id => text()();

  TextColumn get sessionId => text().references(
        ContractionSessionsTable,
        #id,
        onDelete: KeyAction.cascade,
      )();

  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get endedAt => dateTime().nullable()();

  TextColumn get intensity =>
      textEnum<ContractionIntensity>().nullable()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
