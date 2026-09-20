import 'package:learnease_client/learnease_client.dart';

import 'i_rating_service.dart';

export 'i_rating_service.dart';

/// Thin wrapper over the generated rating endpoint.
class RatingService implements IRatingService {
  final EndpointRating _rating;

  RatingService({required this._rating});

  @override
  Future<Rating> submitRating(Rating rating) => _rating.submitRating(rating);

  @override
  Future<RatingSummary> getTutorRatings(String tutorId) =>
      _rating.getTutorRatings(tutorId);

  @override
  Future<RatingSummary> getClassRatings(String sessionId) =>
      _rating.getClassRatings(sessionId);
}
