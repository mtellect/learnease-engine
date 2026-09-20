import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Step-1 demo funnel service contract (F0, POC ch.3.2).
///
/// All demo endpoints delegate to this abstraction so the POC canned data and
/// the future persisted implementation are interchangeable. Persistence will
/// add the max-3 cap, ranked queue with 4h accept windows + cascade,
/// dual-visibility assessments and attribution WITHOUT changing these
/// signatures.
abstract class IDemoService {
  /// Subjects offered for free demos (catalog stub).
  Future<List<DemoSubject>> listSubjects(Session session);

  /// The signed-in parent's children (stub identity: Adaeze + 2 wards).
  Future<List<DemoWard>> myWards(Session session);

  /// Ranked tutor candidates for [subjectCode] (transparent boring ranking).
  Future<List<DemoTutor>> rankTutors(Session session, String subjectCode);

  /// Bookable slots for [tutorId] (tutor weekly availability stub).
  Future<List<DemoSlot>> tutorSlots(Session session, String tutorId);

  /// Confirms a demo booking (canned: always succeeds, owned by house agent).
  Future<DemoBooking> requestDemo(
    Session session,
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  );

  /// Parent-visible post-demo outcome (strengths only, Q9).
  Future<DemoAssessmentView> demoResult(Session session, String bookingId);
}
