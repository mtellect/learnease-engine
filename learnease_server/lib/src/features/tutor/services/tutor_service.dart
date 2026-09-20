import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_tutor_service.dart';

/// Tutor join service (POC): canned stub data so the Flutter tutor wizard is
/// clickable end-to-end with zero backend.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class TutorService implements ITutorService {
  @override
  Future<List<TutorSubjectOption>> listSubjects(Session session) async {
    return [
      TutorSubjectOption(code: 'maths', name: 'Mathematics'),
      TutorSubjectOption(code: 'english', name: 'English'),
      TutorSubjectOption(code: 'science', name: 'Science'),
    ];
  }

  @override
  Future<List<TutorSlotOption>> listSlots(Session session) async {
    return [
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
  }

  @override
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
