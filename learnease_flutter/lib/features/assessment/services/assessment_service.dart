import 'package:learnease_client/learnease_client.dart';

import 'i_assessment_service.dart';

export 'i_assessment_service.dart';

/// Thin wrapper over the generated assessment endpoint.
class AssessmentService implements IAssessmentService {
  final EndpointAssessment _assessment;

  AssessmentService({required this._assessment});

  @override
  Future<TakeHomeDetail> getTakeHomeDetail(String takeHomeId) =>
      _assessment.getTakeHomeDetail(takeHomeId);

  @override
  Future<TakeHomeSubmission> submitTakeHome(
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  ) => _assessment.submitTakeHome(takeHomeId, answers, uploadRef);

  @override
  Future<TakeHome> gradeTakeHome(
    String takeHomeId,
    int grade,
    String feedback,
  ) => _assessment.gradeTakeHome(takeHomeId, grade, feedback);

  @override
  Future<CycleProgress> getCycleProgress(String cycleId) =>
      _assessment.getCycleProgress(cycleId);

  @override
  Future<List<TakeHome>> listSessionTakeHomes(String sessionId) =>
      _assessment.listSessionTakeHomes(sessionId);

  @override
  Future<TakeHome> assignTakeHome({
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required TakeHomeType type,
  }) => _assessment.assignTakeHome(
    TakeHomeAssignRequest(
      sessionId: sessionId,
      subject: subject,
      title: title,
      description: description,
      dueDate: dueDate,
      type: type,
    ),
  );
}
