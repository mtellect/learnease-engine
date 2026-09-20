import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/rating/services/i_rating_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Class & cycle ratings endpoint (POC ch.7.2).
//
// Thin delegation layer over [IRatingService] (registered via [StartupService]).

/// Class and cycle ratings: submit + aggregates (raters hidden).
class RatingEndpoint extends Endpoint {
  IRatingService get _service => GetIt.instance<IRatingService>();

  /// Records a class or cycle rating.
  Future<Rating> submitRating(Session session, Rating rating) =>
      _service.submitRating(session, rating);

  /// Aggregate of a tutor's ratings (feeds assignment ranking).
  Future<RatingSummary> getTutorRatings(Session session, String tutorId) =>
      _service.getTutorRatings(session, tutorId);

  /// Aggregate of ratings for one class session.
  Future<RatingSummary> getClassRatings(Session session, String sessionId) =>
      _service.getClassRatings(session, sessionId);
}
