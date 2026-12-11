import 'package:bloom/core/database/converters/date_only_convert.dart';
import 'package:drift/drift.dart';

class UserProfilesTable extends Table {
  /// Supabase authenticated user ID.
  TextColumn get userId => text()();

  TextColumn get name => text()();

  TextColumn get dateOfBirth =>
      text().map(const DateOnlyConverter()).nullable()();

  TextColumn get country => text().nullable()();

  TextColumn get state => text().nullable()();

  TextColumn get city => text().nullable()();

  TextColumn get avatarUrl => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {userId};
}
