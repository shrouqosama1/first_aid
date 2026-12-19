import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/guide_repository.dart';
import '../../data/guide_topic.dart';

/// Holds the search results. Searches the offline data in Hive.
class SearchCubit extends Cubit<List<GuideTopic>> {
  SearchCubit(this._repository) : super(_repository.getTopics());

  final GuideRepository _repository;

  void search(String query) {
    final q = query.trim().toLowerCase();
    final topics = _repository.getTopics();
    if (q.isEmpty) {
      emit(topics);
      return;
    }
    emit(topics.where((t) {
      return t.title.toLowerCase().contains(q) ||
          t.category.toLowerCase().contains(q) ||
          t.steps.any((s) => s.toLowerCase().contains(q));
    }).toList());
  }
}
