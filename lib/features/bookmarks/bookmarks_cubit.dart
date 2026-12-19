import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

/// Holds the ids of saved topics, stored in the Hive 'bookmarks' box.
class BookmarksCubit extends Cubit<Set<String>> {
  BookmarksCubit() : super(_read());

  static Box get _box => Hive.box('bookmarks');

  static Set<String> _read() => _box.keys.map((k) => k.toString()).toSet();

  bool isSaved(String id) => state.contains(id);

  Future<void> toggle(String id) async {
    if (state.contains(id)) {
      await _box.delete(id);
    } else {
      await _box.put(id, true);
    }
    emit(_read());
  }
}
