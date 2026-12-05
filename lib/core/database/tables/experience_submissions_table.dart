import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_status.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:drift/drift.dart';

class ExperienceSubmissionsTable extends Table {
  TextColumn get id => text()();

  TextColumn get authorId => text().nullable()();

  TextColumn get title => text()();

  TextColumn get story => text()();

  TextColumn get category => textEnum<ExperienceCategory>()();

  TextColumn get attribution => textEnum<ExperienceAttribution>().withDefault(
    Constant(ExperienceAttribution.anonymous.name),
  )();

  TextColumn get displayName => text().nullable()();

  BoolColumn get consentToPublish =>
      boolean().withDefault(const Constant(false))();

  TextColumn get consentVersion => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  TextColumn get moderationStatus => textEnum<ExperienceModerationStatus>()
      .withDefault(Constant(ExperienceModerationStatus.draft.name))();

  TextColumn get syncStatus => textEnum<ExperienceSyncStatus>().withDefault(
    Constant(ExperienceSyncStatus.localOnly.name),
  )();

  TextColumn get moderationFeedback => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
