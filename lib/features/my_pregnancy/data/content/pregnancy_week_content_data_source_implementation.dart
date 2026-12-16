import 'dart:convert';

import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter/services.dart';

class PregnancyWeekContentDataSourceImplementation
    implements PregnancyWeekContentDataSource {
  PregnancyWeekContentDataSourceImplementation({
    this.localeCode = 'en',
  });

  final String localeCode;

  static const String _englishAssetPath =
      'lib/features/my_pregnancy/data/content/pregnancy_week_content.json';

  String get _localizedAssetPath {
    return switch (localeCode) {
      'fr' =>
        'lib/features/my_pregnancy/data/content/pregnancy_week_content_fr.json',
      'es' =>
        'lib/features/my_pregnancy/data/content/pregnancy_week_content_es.json',
      _ => _englishAssetPath,
    };
  }

  Future<String> _loadContent() async {
    if (localeCode == 'en') {
      return rootBundle.loadString(_englishAssetPath);
    }

    try {
      return await rootBundle.loadString(_localizedAssetPath);
    } on FlutterError {
      // Keep the feature usable while a translation is not yet available.
      return rootBundle.loadString(_englishAssetPath);
    }
  }

  @override
  Future<List<PregnancyWeekData>> getPregnancyWeeks() async {
    final jsonString = await _loadContent();
    final decodedJson = jsonDecode(jsonString);

    if (decodedJson is! List) {
      throw const FormatException(
        'Pregnancy week content must be a JSON list',
      );
    }

    final weeks = decodedJson
        .map(
          (item) => PregnancyWeekData.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();

    weeks.sort((a, b) => a.weekNumber.compareTo(b.weekNumber));

    return weeks;
  }
}