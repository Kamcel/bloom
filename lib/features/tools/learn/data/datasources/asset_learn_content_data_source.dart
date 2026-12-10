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
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final entries = decoded['entries'] as List<dynamic>;

    return entries
        .map(
          (item) => LearnEntry.fromJson(Map<String, dynamic>.from(item as Map)),
        )
        .toList(growable: false);
  }
}
