import 'package:learnease_client/learnease_client.dart';

/// Class & cycle ratings backend contract (POC ch.7.2).
abstract class IRatingService {
  Future<Rating> submitRating(Rating rating);

  Future<RatingSummary> getTutorRatings(String tutorId);

  Future<RatingSummary> getClassRatings(String sessionId);
}
