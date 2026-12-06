
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:drift/drift.dart';

class CalmSessionsTable extends Table {
  TextColumn get id => text()();

  TextColumn get practiceId => textEnum<CalmPracticeId>()();

  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get completedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
