import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Tutor join service contract (POC).
///
/// All tutor endpoints delegate to this abstraction so the POC canned data and
/// the future persisted implementation are interchangeable.
abstract class ITutorService {
  /// Subjects a tutor can sign up to teach.
  Future<List<TutorSubjectOption>> listSubjects(Session session);

  /// Weekly time slots a tutor can mark as available.
  Future<List<TutorSlotOption>> listSlots(Session session);

  /// Submits a tutor application (canned: always succeeds).
  Future<TutorApplicationResult> submitApplication(
    Session session,
    TutorApplicationRequest request,
  );
}
