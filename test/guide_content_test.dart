import 'dart:convert';
import 'dart:io';

import 'package:first_aid_starter/data/guide_topic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('guide.json is valid and ids are unique', () {
    final data = jsonDecode(File('assets/data/guide.json').readAsStringSync());
    final topics = (data['topics'] as List)
        .map((t) => GuideTopic.fromMap(t as Map))
        .toList();

    expect(data['version'], isA<int>());
    expect(topics, isNotEmpty);
    expect(topics.map((t) => t.id).toSet().length, topics.length);
  });
}
