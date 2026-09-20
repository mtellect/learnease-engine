import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../services/i_home_service.dart';
import 'tutor_home_state.dart';

/// Tutor home data: sessions + take-homes + wallet via [IHomeService].
///
/// dey_chop provider convention: ValueNotifier + freezed state, guarded
/// load so tab pages can each trigger it safely.
class TutorHomeProvider extends SafeValueNotifier<TutorHomeState> {
  final IHomeService _service;
  bool _loaded = false;

  TutorHomeProvider(this._service) : super(const TutorHomeState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<ClassSession> get sessions => value.sessions;
  List<TakeHome> get takeHomes => value.takeHomes;
  List<TutorStudent> get students => value.students;
  Wallet? get wallet => value.wallet;

  void _updateState(
    TutorHomeState Function(TutorHomeState) cb,
  ) => update(cb);

  Future<void> loadAll() async {
    if (_loaded || value.loading) return;
    _updateState((s) => s.copyWith(loading: true, error: null));
    try {
      final sessions = await _service.tutorSessions();
      final takeHomes = await _service.tutorTakeHomes();
      final wallet = await _service.tutorWallet();
      final students = (await _service.getTutorStudents()).items;
      _loaded = true;
      _updateState(
        (s) => s.copyWith(
          sessions: sessions,
          takeHomes: takeHomes,
          wallet: wallet,
          students: students,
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
