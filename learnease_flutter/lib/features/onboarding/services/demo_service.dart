import 'package:learnease_client/learnease_client.dart';

import '../../../core/client.dart';
import 'i_demo_service.dart';

/// Placeholder Step-1 demo backend: thin wrapper over the generated
/// `client.demo` endpoint (currently canned server responses).
///
/// Stub identity (Adaeze + wards) lives server-side in the placeholder
/// endpoint; Sprint 1 swaps in authenticated users behind this same
/// interface.
class DemoService implements IDemoService {
  @override
  Future<List<DemoWard>> wards() => client.demo.myWards();

  @override
  Future<List<DemoSubject>> subjects() => client.demo.listSubjects();

  @override
  Future<List<DemoTutor>> tutors(String subjectCode) =>
      client.demo.rankTutors(subjectCode);

  @override
  Future<List<DemoSlot>> slots(String tutorId) =>
      client.demo.tutorSlots(tutorId);

  @override
  Future<DemoBooking> book({
    required String wardId,
    required String subjectCode,
    required String tutorId,
    required String slotId,
  }) => client.demo.requestDemo(wardId, subjectCode, tutorId, slotId);

  @override
  Future<DemoAssessmentView> result(String bookingId) =>
      client.demo.demoResult(bookingId);
}

final IDemoService demoService = DemoService();
