import 'package:learnease_client/learnease_client.dart';

/// Learning & assessment backend contract (POC ch.7.1 / 7.3).
abstract class IAssessmentService {
  Future<TakeHomeDetail> getTakeHomeDetail(String takeHomeId);

  Future<TakeHomeSubmission> submitTakeHome(
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  );

  Future<TakeHome> gradeTakeHome(
    String takeHomeId,
    int grade,
    String feedback,
  );

  Future<CycleProgress> getCycleProgress(String cycleId);
}
