import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/curriculum/services/i_curriculum_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

/// Curriculum endpoint (POC ch.11).
class CurriculumEndpoint extends Endpoint {
  ICurriculumService get _service => GetIt.instance<ICurriculumService>();

  /// Available subjects for a given track.
  Future<List<String>> getSubjects(
    Session session,
    CurriculumTrack track,
  ) => _service.getSubjects(session, track);

  /// All topics for a subject and track, flat list.
  Future<List<Topic>> getTopics(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  ) => _service.getTopics(session, subjectCode, track);

  /// Hierarchical topic tree for a subject and track.
  Future<List<TopicNode>> getTopicTree(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  ) => _service.getTopicTree(session, subjectCode, track);

  /// Get a curriculum plan by cycle + subject line.
  Future<CurriculumPlan?> getPlan(
    Session session,
    String cycleId,
    String subjectLineId,
  ) => _service.getPlan(session, cycleId, subjectLineId);

  /// Create or replace a curriculum plan for a subject line.
  Future<CurriculumPlan> createPlan(
    Session session,
    String cycleId,
    String subjectLineId,
    String subjectCode,
    CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  ) => _service.createPlan(
    session,
    cycleId,
    subjectLineId,
    subjectCode,
    track,
    topicIds,
    sessionTopicMap,
  );
}
