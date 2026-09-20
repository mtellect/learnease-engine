import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/tutor/services/i_tutor_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Tutor join endpoint (POC).
//
// Thin delegation layer over [ITutorService] (registered via [StartupService]).
// The service holds the canned POC data; persisted logic replaces it WITHOUT
// changing these signatures.

/// Tutor join flow: subjects, availability, application submission.
class TutorEndpoint extends Endpoint {
  ITutorService get _service => GetIt.instance<ITutorService>();

  /// Subjects a tutor can sign up to teach.
  Future<List<TutorSubjectOption>> listSubjects(Session session) =>
      _service.listSubjects(session);

  /// Weekly time slots a tutor can mark as available.
  Future<List<TutorSlotOption>> listSlots(Session session) =>
      _service.listSlots(session);

  /// Submits a tutor application (canned: always succeeds).
  Future<TutorApplicationResult> submitApplication(
    Session session,
    TutorApplicationRequest request,
  ) => _service.submitApplication(session, request);
}
