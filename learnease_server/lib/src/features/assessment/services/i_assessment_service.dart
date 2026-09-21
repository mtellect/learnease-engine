import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Learning & assessment service contract (POC ch.7).
///
/// Covers take-home work (7.1) and the cycle progress dashboard (7.3).
/// Ratings live in the separate `rating` feature (7.2).
abstract class IAssessmentService {
  /// A take-home with its objective questions and any submission (7.1).
  Future<TakeHomeDetail> getTakeHomeDetail(
    Session session,
    String takeHomeId,
  );

  /// Submits a take-home; objective answers auto-grade, LATE is derived (7.1).
  Future<TakeHomeSubmission> submitTakeHome(
    Session session,
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  );

  /// Tutor grades a theory take-home at their discretion (7.1).
  Future<TakeHome> gradeTakeHome(
    Session session,
    String takeHomeId,
    int grade,
    String feedback,
  );

  /// Cycle dashboard: sessions, attendance %, take-home %, grades (7.3).
  Future<CycleProgress> getCycleProgress(Session session, String cycleId);

  /// Take-homes attached to one session, oldest first (ch.8.1).
  ///
  /// Drives the in-session handoff tab: tutor assigns, student reviews.
  Future<List<TakeHome>> listSessionTakeHomes(
    Session session,
    String sessionId,
  );

  /// Tutor assigns a take-home to a session (ch.8.1, POC: in-memory mock).
  Future<TakeHome> assignTakeHome(
    Session session,
    TakeHomeAssignRequest request,
  );
}
