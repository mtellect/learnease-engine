import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/assessment/services/i_assessment_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Learning & assessment endpoint (POC ch.7).
//
// Thin delegation layer over [IAssessmentService] (registered via
// [StartupService]). The service holds the canned POC data; persisted logic
// replaces it WITHOUT changing these signatures.

/// Take-home work and the cycle progress dashboard.
class AssessmentEndpoint extends Endpoint {
  IAssessmentService get _service => GetIt.instance<IAssessmentService>();

  /// A take-home with its objective questions and any submission (7.1).
  Future<TakeHomeDetail> getTakeHomeDetail(
    Session session,
    String takeHomeId,
  ) => _service.getTakeHomeDetail(session, takeHomeId);

  /// Submits a take-home; objective answers auto-grade, LATE is derived (7.1).
  Future<TakeHomeSubmission> submitTakeHome(
    Session session,
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  ) => _service.submitTakeHome(session, takeHomeId, answers, uploadRef);

  /// Tutor grades a theory take-home at their discretion (7.1).
  Future<TakeHome> gradeTakeHome(
    Session session,
    String takeHomeId,
    int grade,
    String feedback,
  ) => _service.gradeTakeHome(session, takeHomeId, grade, feedback);

  /// Cycle dashboard: sessions, attendance %, take-home %, grades (7.3).
  Future<CycleProgress> getCycleProgress(Session session, String cycleId) =>
      _service.getCycleProgress(session, cycleId);

  /// Take-homes attached to one session (ch.8.1) — in-session handoff tab.
  Future<List<TakeHome>> listSessionTakeHomes(
    Session session,
    String sessionId,
  ) => _service.listSessionTakeHomes(session, sessionId);

  /// Tutor assigns a take-home to a session (ch.8.1).
  Future<TakeHome> assignTakeHome(
    Session session,
    TakeHomeAssignRequest request,
  ) => _service.assignTakeHome(session, request);
}
