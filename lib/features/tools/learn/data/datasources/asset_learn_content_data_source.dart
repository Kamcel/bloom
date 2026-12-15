import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/models/learn_entry.dart';
import 'learn_content_data_source.dart';

class AssetLearnContentDataSource implements LearnContentDataSource {
  AssetLearnContentDataSource({
    AssetBundle? bundle,
    this.assetPath =
        'lib/features/tools/learn/data/contents/learn_content.json',
  }) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;
  final String assetPath;

  @override
  Future<List<LearnEntry>> getAllEntries() async {
    final raw = await _bundle.loadString(assetPath);
    final decoded = jsonDecode(raw);

    final List<dynamic> entries;

    if (decoded is List) {
      entries = decoded;
    } else if (decoded is Map<String, dynamic> && decoded['entries'] is List) {
      entries = decoded['entries'] as List<dynamic>;
    } else {
      throw const FormatException(
        'Learn content must be a JSON array or an object containing entries.',
      );
    }

    return entries
        .map((item) {
          if (item is! Map) {
            throw const FormatException('Invalid Learn entry format.');
          }

          return LearnEntry.fromJson(Map<String, dynamic>.from(item));
        })
        .toList(growable: false);
  }
}
