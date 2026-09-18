import 'package:learnease_client/learnease_client.dart';

import 'i_demo_service.dart';

export 'i_demo_service.dart';

/// Placeholder Step-1 demo backend: thin wrapper over the generated
/// demo endpoint (currently canned server responses).
///
/// The endpoint is constructor-injected so the service is resolved through
/// `core/startup` (get_it), never a global. Stub identity (Adaeze + wards)
/// lives server-side in the placeholder endpoint; Sprint 1 swaps in
/// authenticated users behind the same [IDemoService] interface.
class DemoService implements IDemoService {
  final EndpointDemo _demo;

  DemoService({required this._demo});

  @override
  Future<List<DemoWard>> wards() => _demo.myWards();

  @override
  Future<List<DemoSubject>> subjects() => _demo.listSubjects();

  @override
  Future<List<DemoTutor>> tutors(String subjectCode) =>
      _demo.rankTutors(subjectCode);

  @override
  Future<List<DemoSlot>> slots(String tutorId) =>
      _demo.tutorSlots(tutorId);

  @override
  Future<DemoBooking> book({
    required String wardId,
    required String subjectCode,
    required String tutorId,
    required String slotId,
  }) => _demo.requestDemo(wardId, subjectCode, tutorId, slotId);

  @override
  Future<DemoAssessmentView> result(String bookingId) =>
      _demo.demoResult(bookingId);
}
