// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mood_dao.dart';

// ignore_for_file: type=lint
mixin _$MoodDaoMixin on DatabaseAccessor<AppDatabase> {
  $MoodEntriesTableTable get moodEntriesTable =>
      attachedDatabase.moodEntriesTable;
  MoodDaoManager get managers => MoodDaoManager(this);
}

class MoodDaoManager {
  final _$MoodDaoMixin _db;
  MoodDaoManager(this._db);
  $$MoodEntriesTableTableTableManager get moodEntriesTable =>
      $$MoodEntriesTableTableTableManager(
        _db.attachedDatabase,
        _db.moodEntriesTable,
      );
}
