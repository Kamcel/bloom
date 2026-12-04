import 'package:drift/drift.dart';

import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';

class MoodEntriesTable extends Table {
  TextColumn get id => text()();

  /// Local calendar date in YYYY-MM-DD format.
  TextColumn get date => text()();

  DateTimeColumn get createdAt => dateTime()();

  TextColumn get mood => textEnum<MoodType>()();

  TextColumn get note => text().nullable()();

  BoolColumn get offeredSupport =>
      boolean().withDefault(const Constant(false))();

  TextColumn get supportResponse =>
      textEnum<MoodSupportResponse>()
          .withDefault(Constant(MoodSupportResponse.none.name))();

  TextColumn get journalEntryId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  /// A mother can have only one mood entry per day.
  @override
  List<Set<Column>> get uniqueKeys => [
    {date},
  ];
}