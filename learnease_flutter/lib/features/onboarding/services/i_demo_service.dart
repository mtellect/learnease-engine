import 'package:learnease_client/learnease_client.dart';

/// Step-1 demo data contract (F0). Screens depend on this interface;
/// Sprint 1 swaps implementations without touching callers.
abstract class IDemoService {
  Future<List<DemoWard>> wards();
  Future<List<DemoSubject>> subjects();
  Future<List<DemoTutor>> tutors(String subjectCode);
  Future<List<DemoSlot>> slots(String tutorId);
  Future<DemoBooking> book({
    required String wardId,
    required String subjectCode,
    required String tutorId,
    required String slotId,
  });
  Future<DemoAssessmentView> result(String bookingId);
}
