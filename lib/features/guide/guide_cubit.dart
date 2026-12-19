import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/guide_repository.dart';
import '../../data/guide_topic.dart';

/// Holds the list of topics. Reads from Hive and updates when synced.
class GuideCubit extends Cubit<List<GuideTopic>> {
  GuideCubit(this._repository) : super(_repository.getTopics()) {
    _subscription = _repository.watchTopics().listen(emit);
  }

  final GuideRepository _repository;
  late final StreamSubscription<List<GuideTopic>> _subscription;

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
