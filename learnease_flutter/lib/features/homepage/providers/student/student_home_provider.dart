import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../services/i_home_service.dart';
import 'student_home_state.dart';

/// Student home data: sessions + take-homes via [IHomeService].
///
/// dey_chop provider convention: ValueNotifier + freezed state, guarded
/// load so tab pages can each trigger it safely.
class StudentHomeProvider extends ValueNotifier<StudentHomeState> {
  final IHomeService _service;
  bool _loaded = false;

  StudentHomeProvider(this._service) : super(const StudentHomeState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<ClassSession> get sessions => value.sessions;
  List<TakeHome> get takeHomes => value.takeHomes;

  void _updateState(
    StudentHomeState Function(StudentHomeState) cb,
  ) => value = cb(value);

  Future<void> loadAll() async {
    if (_loaded || value.loading) return;
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final results = await Future.wait([
        _service.studentSessions(),
        _service.studentTakeHomes(),
      ]);
      _loaded = true;
      _updateState(
        (s) => s.copyWith(
          sessions: results[0] as List<ClassSession>,
          takeHomes: results[1] as List<TakeHome>,
          loading: false,
        ),
      );
    } catch (e) {
      _updateState((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> refresh() async {
    _loaded = false;
    await loadAll();
  }
}
