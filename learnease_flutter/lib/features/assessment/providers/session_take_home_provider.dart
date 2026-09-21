import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';

import '../services/i_assessment_service.dart';

/// In-session take-home handoff state (ch.8.1).
///
/// Per-session provider created by the whiteboard shell: the tutor assigns
/// work during class, the student reviews what was set.
class SessionTakeHomeState {
  final bool loading;
  final bool assigning;
  final String? error;
  final List<TakeHome> takeHomes;

  const SessionTakeHomeState({
    this.loading = false,
    this.assigning = false,
    this.error,
    this.takeHomes = const [],
  });

  SessionTakeHomeState copyWith({
    bool? loading,
    bool? assigning,
    String? error,
    List<TakeHome>? takeHomes,
  }) => SessionTakeHomeState(
    loading: loading ?? this.loading,
    assigning: assigning ?? this.assigning,
    error: error,
    takeHomes: takeHomes ?? this.takeHomes,
  );
}

/// Loads and assigns the take-homes attached to one live session.
class SessionTakeHomeProvider extends SafeValueNotifier<SessionTakeHomeState> {
  final IAssessmentService _service;
  final String sessionId;

  SessionTakeHomeProvider(
    this._service, {
    required this.sessionId,
  }) : super(const SessionTakeHomeState());

  bool get loading => value.loading;
  bool get assigning => value.assigning;
  String? get error => value.error;
  List<TakeHome> get takeHomes => value.takeHomes;

  /// Loads the session's take-homes (idempotent).
  Future<void> load() async {
    if (value.loading || value.takeHomes.isNotEmpty) return;
    update((s) => s.copyWith(loading: true, error: null));
    try {
      final list = await _service.listSessionTakeHomes(sessionId);
      update((s) => s.copyWith(takeHomes: list, loading: false));
    } catch (e) {
      update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  /// Tutor assigns a take-home to this session; the list grows on success.
  Future<bool> assign({
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required TakeHomeType type,
  }) async {
    if (value.assigning) return false;
    update((s) => s.copyWith(assigning: true, error: null));
    try {
      final created = await _service.assignTakeHome(
        sessionId: sessionId,
        subject: subject,
        title: title,
        description: description,
        dueDate: dueDate,
        type: type,
      );
      update(
        (s) => s.copyWith(
          takeHomes: [...s.takeHomes, created],
          assigning: false,
        ),
      );
      return true;
    } catch (e) {
      update((s) => s.copyWith(error: '$e', assigning: false));
      return false;
    }
  }
}
