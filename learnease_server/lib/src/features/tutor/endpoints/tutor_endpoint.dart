import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Tutor join placeholder endpoint (POC).
//
// PLACEHOLDER (Sprint 1): every method returns canned stub data so the
// Flutter tutor wizard is clickable end-to-end with zero backend. Sprint 1
// replaces the bodies with persisted logic WITHOUT changing these signatures.

/// Tutor join flow: subjects, availability, application submission.
class TutorEndpoint extends Endpoint {
  static final _subjects = [
    TutorSubjectOption(code: 'maths', name: 'Mathematics'),
    TutorSubjectOption(code: 'english', name: 'English'),
    TutorSubjectOption(code: 'science', name: 'Science'),
  ];

  static final _slots = [
    TutorSlotOption(id: 'mon-16', label: 'Mon 4:00 PM'),
    TutorSlotOption(id: 'mon-17', label: 'Mon 5:00 PM'),
    TutorSlotOption(id: 'tue-16', label: 'Tue 4:00 PM'),
    TutorSlotOption(id: 'tue-17', label: 'Tue 5:00 PM'),
    TutorSlotOption(id: 'wed-16', label: 'Wed 4:00 PM'),
    TutorSlotOption(id: 'wed-17', label: 'Wed 5:00 PM'),
    TutorSlotOption(id: 'thu-16', label: 'Thu 4:00 PM'),
    TutorSlotOption(id: 'thu-17', label: 'Thu 5:00 PM'),
    TutorSlotOption(id: 'fri-16', label: 'Fri 4:00 PM'),
    TutorSlotOption(id: 'fri-17', label: 'Fri 5:00 PM'),
  ];

  /// Subjects a tutor can sign up to teach.
  Future<List<TutorSubjectOption>> listSubjects(Session session) async {
    return _subjects;
  }

  /// Weekly time slots a tutor can mark as available.
  Future<List<TutorSlotOption>> listSlots(Session session) async {
    return _slots;
  }

  /// Submits a tutor application (canned: always succeeds).
  Future<TutorApplicationResult> submitApplication(
    Session session,
    TutorApplicationRequest request,
  ) async {
    return TutorApplicationResult(
      applicationId: 'tut-app-001',
      status: 'pending_review',
    );
  }
}
