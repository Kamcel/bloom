
import 'package:bloom/features/tools/phr/data/models/phr_record_category.dart';
import 'package:drift/drift.dart';

class PhrRecordsTable extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get category => textEnum<PhrRecordCategory>()();

  DateTimeColumn get recordDate => dateTime()();

  TextColumn get description => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
