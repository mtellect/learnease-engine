import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../services/i_home_service.dart';
import 'agent_home_state.dart';

/// Agent home data: tutor list via [IHomeService].
///
/// dey_chop provider convention: ValueNotifier + freezed state, guarded
/// load so tab pages can each trigger it safely.
class AgentHomeProvider extends ValueNotifier<AgentHomeState> {
  final IHomeService _service;
  bool _loaded = false;

  AgentHomeProvider(this._service) : super(const AgentHomeState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<TutorStudent> get tutors => value.tutors;
  String? get search => value.search;

  void _updateState(AgentHomeState Function(AgentHomeState) cb) =>
      value = cb(value);

  Future<void> loadAll({String? search}) async {
    if (_loaded && search == null) return;
    _updateState((s) => s.copyWith(loading: true, error: null, search: search));
    try {
      final response = await _service.getAgentTutors(search: search);
      _loaded = true;
      _updateState((s) => s.copyWith(tutors: response.items, loading: false));
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> refresh() async {
    _loaded = false;
    await loadAll(search: value.search);
  }
}
