import 'package:learnease_client/learnease_client.dart';

/// Cycles & enrollment backend contract (POC ch.4).
abstract class IEnrollmentService {
  Future<EnrollmentListResponse> listEnrollments({
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'createdAt',
    bool ascending = false,
  });

  Future<Enrollment> getEnrollment(String id);

  Future<List<Cycle>> listChildCycles(String childId);

  Future<Cycle> getCycle(String id);

  Future<EnrollmentOffer> getOffer(String offerId);

  Future<Enrollment> acceptOffer(String offerId);

  Future<Cycle> attemptAddSubject(String cycleId, String subject);

  Future<RescheduleRequest> requestReschedule(RescheduleRequest request);

  Future<RescheduleRequest> approveReschedule(String requestId);

  Future<Cycle> requestRetake(String cycleId);

  Future<Cycle> approveRetake(String cycleId);

  Future<Cycle> completeCycle(String cycleId);

  Future<List<SessionAttendance>> listAttendance(String cycleId);
}
