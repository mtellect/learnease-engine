import 'package:learnease_client/learnease_client.dart';

/// Learning & assessment backend contract (POC ch.7.1 / 7.3).
abstract class IAssessmentService {
  Future<TakeHomeDetail> getTakeHomeDetail(String takeHomeId);

  Future<TakeHomeSubmission> submitTakeHome(
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  );

  Future<TakeHome> gradeTakeHome(
    String takeHomeId,
    int grade,
    String feedback,
  );

  Future<CycleProgress> getCycleProgress(String cycleId);

  /// Take-homes attached to one session (ch.8.1) — in-session handoff tab.
  Future<List<TakeHome>> listSessionTakeHomes(String sessionId);

  /// Tutor assigns a take-home to a session (ch.8.1).
  Future<TakeHome> assignTakeHome({
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required TakeHomeType type,
  });
}
