import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Class & cycle ratings service contract (POC ch.7.2).
///
/// Parents/students rate each class and each cycle; aggregates are visible to
/// both sides while individual raters stay hidden.
abstract class IRatingService {
  /// Records a class or cycle rating.
  Future<Rating> submitRating(Session session, Rating rating);

  /// Aggregate of a tutor's ratings (feeds assignment ranking).
  Future<RatingSummary> getTutorRatings(Session session, String tutorId);

  /// Aggregate of ratings for one class session.
  Future<RatingSummary> getClassRatings(Session session, String sessionId);
}
