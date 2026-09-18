import 'package:learnease_client/learnease_client.dart';

import 'i_tutor_join_service.dart';

export 'i_tutor_join_service.dart';

/// Tutor join backend: thin wrapper over the generated tutor endpoint.
class TutorJoinService implements ITutorJoinService {
  final EndpointTutor _tutor;

  TutorJoinService({required this._tutor});

  @override
  Future<List<TutorSubjectOption>> availableSubjects() =>
      _tutor.listSubjects();

  @override
  Future<List<TutorSlotOption>> availableSlots() => _tutor.listSlots();

  @override
  Future<TutorApplicationResult> submit(TutorApplicationRequest request) =>
      _tutor.submitApplication(request);
}
