import 'package:bloom/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

abstract final class MovementFormat {
  static String duration(Duration duration, AppLocalizations l10n) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    return '$hours${l10n.movementHours} $minutes${l10n.movementMinutes}';
  }

  static String clock(DateTime date) =>
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';

  static String date(DateTime date, String locale) =>
      DateFormat.yMd(locale).format(date);

  static String shortDate(DateTime date, String locale) =>
      DateFormat.MMMd(locale).format(date);

  static String month(DateTime date, String locale) =>
      DateFormat.MMM(locale).format(date);

  static String weekday(DateTime date, String locale) =>
      DateFormat.EEEE(locale).format(date);

  static String fullDate(DateTime date, String locale) =>
      DateFormat.yMMMMd(locale).format(date);
}
