import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/enrollment/services/i_enrollment_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Cycles & enrollment endpoint (POC ch.4).
//
// Thin delegation layer over [IEnrollmentService] (registered via
// [StartupService]). The service holds the canned POC data; persisted logic
// replaces it WITHOUT changing these signatures.

/// Cycles, subject lines, enrollments, offers, reschedules, retakes.
class EnrollmentEndpoint extends Endpoint {
  IEnrollmentService get _service => GetIt.instance<IEnrollmentService>();

  /// Agent console: enrollments with optional status filter/search/paging.
  Future<EnrollmentListResponse> listEnrollments(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'createdAt',
    bool ascending = false,
  }) => _service.listEnrollments(
    session,
    status: status,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  /// A single enrollment by id.
  Future<Enrollment> getEnrollment(Session session, String id) =>
      _service.getEnrollment(session, id);

  /// All cycles for one child (parent/student view).
  Future<List<Cycle>> listChildCycles(Session session, String childId) =>
      _service.listChildCycles(session, childId);

  /// A single cycle by id.
  Future<Cycle> getCycle(Session session, String id) =>
      _service.getCycle(session, id);

  /// The Step-3 offer a parent is being asked to accept.
  Future<EnrollmentOffer> getOffer(Session session, String offerId) =>
      _service.getOffer(session, offerId);

  /// Accepts [offerId] and creates the active enrollment + cycle (ch.4.3).
  Future<Enrollment> acceptOffer(Session session, String offerId) =>
      _service.acceptOffer(session, offerId);

  /// Adds a subject line, or throws [CycleLockedException] when locked (ch.4.4).
  Future<Cycle> attemptAddSubject(
    Session session,
    String cycleId,
    String subject,
  ) => _service.attemptAddSubject(session, cycleId, subject);

  /// Requests a reschedule for agent approval (ch.4.5).
  Future<RescheduleRequest> requestReschedule(
    Session session,
    RescheduleRequest request,
  ) => _service.requestReschedule(session, request);

  /// Approves a pending reschedule (ch.4.5).
  Future<RescheduleRequest> approveReschedule(
    Session session,
    String requestId,
  ) => _service.approveReschedule(session, requestId);

  /// Offers a free retake of a completed cycle (ch.4.7).
  Future<Cycle> requestRetake(Session session, String cycleId) =>
      _service.requestRetake(session, cycleId);

  /// Approves the retake: clones the cycle into a fresh active cycle (ch.4.7).
  Future<Cycle> approveRetake(Session session, String cycleId) =>
      _service.approveRetake(session, cycleId);

  /// Completes a cycle (ch.4.8).
  Future<Cycle> completeCycle(Session session, String cycleId) =>
      _service.completeCycle(session, cycleId);

  /// Attendance records for a cycle (ch.4.6).
  Future<List<SessionAttendance>> listAttendance(
    Session session,
    String cycleId,
  ) => _service.listAttendance(session, cycleId);
}
