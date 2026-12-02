import 'dart:convert';

import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter/services.dart';

class PregnancyWeekContentDataSourceImplementation
    implements PregnancyWeekContentDataSource {
  static const String _assetPath =
      'lib/features/my_pregnancy/data/content/pregnancy_week_content.json';

  @override
  Future<List<PregnancyWeekData>> getPregnancyWeeks() async {
    final jsonString = await rootBundle.loadString(_assetPath);

    final decodedJson = jsonDecode(jsonString);

    if (decodedJson is! List) {
      throw const FormatException('Pregnancy week content must be a JSON list');
    }
    final weeks = decodedJson
        .map((item) => PregnancyWeekData.fromJson(item as Map<String, dynamic>))
        .toList();

    weeks.sort((a, b) => a.weekNumber.compareTo(b.weekNumber));
    return weeks;
  }
}
