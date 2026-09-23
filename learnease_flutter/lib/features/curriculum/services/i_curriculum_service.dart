import 'package:learnease_client/learnease_client.dart';

/// Curriculum data contract (POC ch.11).
abstract class ICurriculumService {
  Future<List<String>> getSubjects(CurriculumTrack track);
  Future<List<Topic>> getTopics(String subjectCode, CurriculumTrack track);
  Future<List<TopicNode>> getTopicTree(
    String subjectCode,
    CurriculumTrack track,
  );
  Future<CurriculumPlan?> getPlan(String cycleId, String subjectLineId);
  Future<CurriculumPlan> createPlan(
    String cycleId,
    String subjectLineId,
    String subjectCode,
    CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  );
}
