import 'package:learnease_client/learnease_client.dart';

import 'i_curriculum_service.dart';

/// Curriculum service wrapping the generated [EndpointCurriculum].
class CurriculumService implements ICurriculumService {
  final EndpointCurriculum _curriculum;

  CurriculumService({required EndpointCurriculum curriculum})
    : _curriculum = curriculum;

  @override
  Future<List<String>> getSubjects(CurriculumTrack track) =>
      _curriculum.getSubjects(track);

  @override
  Future<List<Topic>> getTopics(String subjectCode, CurriculumTrack track) =>
      _curriculum.getTopics(subjectCode, track);

  @override
  Future<List<TopicNode>> getTopicTree(
    String subjectCode,
    CurriculumTrack track,
  ) => _curriculum.getTopicTree(subjectCode, track);

  @override
  Future<CurriculumPlan?> getPlan(String cycleId, String subjectLineId) =>
      _curriculum.getPlan(cycleId, subjectLineId);

  @override
  Future<CurriculumPlan> createPlan(
    String cycleId,
    String subjectLineId,
    String subjectCode,
    CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  ) => _curriculum.createPlan(
    cycleId,
    subjectLineId,
    subjectCode,
    track,
    topicIds,
    sessionTopicMap,
  );
}
