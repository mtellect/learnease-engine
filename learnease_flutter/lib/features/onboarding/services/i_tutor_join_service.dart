import 'package:learnease_client/learnease_client.dart';

/// Tutor join data contract. Sprint 1 swaps for real endpoint.
abstract class ITutorJoinService {
  Future<List<TutorSubjectOption>> availableSubjects();
  Future<List<TutorSlotOption>> availableSlots();
  Future<TutorApplicationResult> submit(TutorApplicationRequest request);
}
