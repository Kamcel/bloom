
import 'package:drift/drift.dart';

import 'package:bloom/features/support/features/contraction_tracker/data/models/contraction_session_status.dart';

class ContractionSessionsTable extends Table {
  TextColumn get id => text()();

  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get endedAt => dateTime().nullable()();

  TextColumn get status =>
      textEnum<ContractionSessionStatus>()();

  @override
  Set<Column> get primaryKey => {id};
}
