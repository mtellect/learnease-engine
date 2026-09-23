import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Curriculum pipeline contract (POC ch.11).
///
/// Provides the topic tree for each subject × track, and the per-cycle
/// curriculum plans that map topics to sessions.
abstract class ICurriculumService {
  /// Available subjects for a given track.
  Future<List<String>> getSubjects(
    Session session,
    CurriculumTrack track,
  );

  /// All topics for a subject and track, flat list.
  Future<List<Topic>> getTopics(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  );

  /// Hierarchical topic tree for a subject and track.
  Future<List<TopicNode>> getTopicTree(
    Session session,
    String subjectCode,
    CurriculumTrack track,
  );

  /// Get a curriculum plan by cycle + subject line.
  Future<CurriculumPlan?> getPlan(
    Session session,
    String cycleId,
    String subjectLineId,
  );

  /// Create or replace a curriculum plan for a subject line.
  Future<CurriculumPlan> createPlan(
    Session session,
    String cycleId,
    String subjectLineId,
    String subjectCode,
    CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  );
}
