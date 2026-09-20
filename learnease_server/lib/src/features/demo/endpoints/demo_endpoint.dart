import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/demo/services/i_demo_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Step-1 demo funnel endpoint (F0, POC ch.3.2).
//
// Thin delegation layer over [IDemoService] (registered via [StartupService]).
// The service holds the canned POC data; persisted logic replaces it WITHOUT
// changing these signatures — the generated client stays compatible.

/// Step-1 demo funnel (free per-subject demos, tutor matching, booking).
class DemoEndpoint extends Endpoint {
  IDemoService get _service => GetIt.instance<IDemoService>();

  /// Subjects offered for free demos (catalog stub).
  Future<List<DemoSubject>> listSubjects(Session session) =>
      _service.listSubjects(session);

  /// The signed-in parent's children (stub identity: Adaeze + 2 wards).
  Future<List<DemoWard>> myWards(Session session) => _service.myWards(session);

  /// Ranked tutor candidates for [subjectCode] (transparent boring ranking).
  Future<List<DemoTutor>> rankTutors(Session session, String subjectCode) =>
      _service.rankTutors(session, subjectCode);

  /// Bookable slots for [tutorId] (tutor weekly availability stub).
  Future<List<DemoSlot>> tutorSlots(Session session, String tutorId) =>
      _service.tutorSlots(session, tutorId);

  /// Confirms a demo booking (canned: always succeeds, owned by house agent).
  Future<DemoBooking> requestDemo(
    Session session,
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  ) => _service.requestDemo(session, wardId, subjectCode, tutorId, slotId);

  /// Parent-visible post-demo outcome (strengths only, Q9).
  Future<DemoAssessmentView> demoResult(Session session, String bookingId) =>
      _service.demoResult(session, bookingId);
}
