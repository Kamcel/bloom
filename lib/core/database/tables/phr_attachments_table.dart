
import 'package:drift/drift.dart';

import 'phr_records_table.dart';

class PhrAttachmentsTable extends Table {
  TextColumn get id => text()();

  TextColumn get recordId => text().references(
    PhrRecordsTable,
    #id,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get fileName => text()();

  TextColumn get localPath => text()();

  TextColumn get mimeType => text()();

  IntColumn get sizeBytes => integer()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
