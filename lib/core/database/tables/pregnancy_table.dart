import 'package:bloom/core/database/converters/date_only_convert.dart';
import 'package:bloom/core/models/dating_method.dart';
import 'package:drift/drift.dart';

/// The permanent pregnancy record (single row, id 1).
/// Personal details (name, date of birth, location) deliberately stay out.
/// Week and day are derived from the due date, never stored.
class PregnancyTable extends Table {
  IntColumn get id => integer()();

  TextColumn get datingMethod => textEnum<DatingMethod>().nullable()();

  // Last menstrual period
  TextColumn get lastMenstrualPeriod =>
      text().map(const DateOnlyConverter()).nullable()();
  BoolColumn get cyclesRegular => boolean().nullable()();
  IntColumn get cycleLengthDays => integer().nullable()();

  // Conception
  TextColumn get conceptionDate =>
      text().map(const DateOnlyConverter()).nullable()();

  // IVF
  TextColumn get ivfTransferDate =>
      text().map(const DateOnlyConverter()).nullable()();
  IntColumn get ivfEmbryoAgeDays => integer().nullable()();

  // Ultrasound
  TextColumn get ultrasoundDate =>
      text().map(const DateOnlyConverter()).nullable()();
  IntColumn get ultrasoundGestationalWeeks => integer().nullable()();
  IntColumn get ultrasoundGestationalDays => integer().nullable()();

  // Due dates: three different provenances, kept apart on purpose.
  TextColumn get knownDueDate =>
      text().map(const DateOnlyConverter()).nullable()(); // user-supplied
  TextColumn get providerConfirmedDueDate =>
      text().map(const DateOnlyConverter()).nullable()(); // clinician
  TextColumn get estimatedDueDate =>
      text().map(const DateOnlyConverter()).nullable()(); // calculated

  BoolColumn get isFirstPregnancy => boolean().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
