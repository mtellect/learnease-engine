import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Cycles & enrollment service contract (POC ch.4).
///
/// The endpoint delegates to this abstraction so the POC canned data and the
/// future persisted implementation are interchangeable. A cycle is created by
/// accepting a Step-3 [EnrollmentOffer]; it holds one [SubjectLine] per subject
/// and is hard-locked while active.
abstract class IEnrollmentService {
  /// Agent console: enrollments with optional status filter/search/paging.
  Future<EnrollmentListResponse> listEnrollments(
    Session session, {
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'createdAt',
    bool ascending = false,
  });

  /// A single enrollment by id.
  Future<Enrollment> getEnrollment(Session session, String id);

  /// All cycles for one child (parent/student view).
  Future<List<Cycle>> listChildCycles(Session session, String childId);

  /// A single cycle by id.
  Future<Cycle> getCycle(Session session, String id);

  /// The Step-3 offer a parent is being asked to accept.
  Future<EnrollmentOffer> getOffer(Session session, String offerId);

  /// Accepts [offerId] and creates the active enrollment + cycle (ch.4.3).
  Future<Enrollment> acceptOffer(Session session, String offerId);

  /// Adds a subject line, or throws [CycleLockedException] when locked (ch.4.4).
  Future<Cycle> attemptAddSubject(
    Session session,
    String cycleId,
    String subject,
  );

  /// Requests a reschedule for agent approval (ch.4.5).
  Future<RescheduleRequest> requestReschedule(
    Session session,
    RescheduleRequest request,
  );

  /// Approves a pending reschedule (ch.4.5).
  Future<RescheduleRequest> approveReschedule(
    Session session,
    String requestId,
  );

  /// Offers a free retake of a completed cycle (ch.4.7).
  Future<Cycle> requestRetake(Session session, String cycleId);

  /// Approves the retake: clones the cycle into a fresh active cycle (ch.4.7).
  Future<Cycle> approveRetake(Session session, String cycleId);

  /// Completes a cycle: closes sessions, unlocks PND downstream (ch.4.8).
  Future<Cycle> completeCycle(Session session, String cycleId);

  /// Attendance records for a cycle (ch.4.6).
  Future<List<SessionAttendance>> listAttendance(
    Session session,
    String cycleId,
  );
}
