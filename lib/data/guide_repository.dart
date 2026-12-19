import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'guide_api.dart';
import 'guide_topic.dart';

class GuideRepository {
  GuideRepository({GuideApi? api}) : _api = api ?? GuideApi();

  final GuideApi _api;
  Box get _box => Hive.box('guide');

  /// Offline data. The UI reads only from here.
  List<GuideTopic> getTopics() => (_box.get('topics', defaultValue: []) as List)
      .map((t) => GuideTopic.fromMap(t as Map))
      .toList();

  /// Emits the new list whenever the content changes.
  Stream<List<GuideTopic>> watchTopics() =>
      _box.watch(key: 'topics').map((_) => getTopics());

  /// Loads the bundled JSON on first launch or after an app update.
  Future<void> seed() async {
    final text = await rootBundle.loadString('assets/data/guide.json');
    await _saveIfNewer(text);
  }

  /// Downloads newer content. Failing (e.g. offline) is fine.
  Future<void> sync() async {
    try {
      await _saveIfNewer(await _api.fetchGuide());
    } catch (e) {
      debugPrint('Sync skipped: $e');
    }
  }

  Future<void> _saveIfNewer(String text) async {
    final data = jsonDecode(text) as Map<String, dynamic>;
    final version = data['version'] as int;
    if (version <= (_box.get('version', defaultValue: 0) as int)) return;

    final topics = data['topics'] as List;
    // Parse everything first so bad data never replaces good data.
    for (final t in topics) {
      GuideTopic.fromMap(t as Map);
    }
    await _box.putAll({'topics': topics, 'version': version});
  }
}
