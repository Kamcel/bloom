
import 'package:drift/drift.dart';

class JournalEntriesTable extends Table {
  TextColumn get id => text()();

  TextColumn get entryType => text()();

  TextColumn get title => text().nullable()();

  TextColumn get body => text()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  TextColumn get linkedEntityType => text().nullable()();

  TextColumn get linkedEntityId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
