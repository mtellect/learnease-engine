import 'package:learnease_client/learnease_client.dart';

import 'i_enrollment_service.dart';

export 'i_enrollment_service.dart';

/// Thin wrapper over the generated enrollment endpoint.
class EnrollmentService implements IEnrollmentService {
  final EndpointEnrollment _enrollment;

  EnrollmentService({required this._enrollment});

  @override
  Future<EnrollmentListResponse> listEnrollments({
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
    String orderBy = 'createdAt',
    bool ascending = false,
  }) => _enrollment.listEnrollments(
    status: status,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
    orderBy: orderBy,
    ascending: ascending,
  );

  @override
  Future<Enrollment> getEnrollment(String id) => _enrollment.getEnrollment(id);

  @override
  Future<List<Cycle>> listChildCycles(String childId) =>
      _enrollment.listChildCycles(childId);

  @override
  Future<Cycle> getCycle(String id) => _enrollment.getCycle(id);

  @override
  Future<EnrollmentOffer> getOffer(String offerId) =>
      _enrollment.getOffer(offerId);

  @override
  Future<Enrollment> acceptOffer(String offerId) =>
      _enrollment.acceptOffer(offerId);

  @override
  Future<Cycle> attemptAddSubject(String cycleId, String subject) =>
      _enrollment.attemptAddSubject(cycleId, subject);

  @override
  Future<RescheduleRequest> requestReschedule(RescheduleRequest request) =>
      _enrollment.requestReschedule(request);

  @override
  Future<RescheduleRequest> approveReschedule(String requestId) =>
      _enrollment.approveReschedule(requestId);

  @override
  Future<Cycle> requestRetake(String cycleId) =>
      _enrollment.requestRetake(cycleId);

  @override
  Future<Cycle> approveRetake(String cycleId) =>
      _enrollment.approveRetake(cycleId);

  @override
  Future<Cycle> completeCycle(String cycleId) =>
      _enrollment.completeCycle(cycleId);

  @override
  Future<List<SessionAttendance>> listAttendance(String cycleId) =>
      _enrollment.listAttendance(cycleId);
}
