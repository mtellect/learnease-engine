import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_rating_service.dart';

/// Class & cycle ratings service (POC ch.7.2): canned, in-memory data.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class RatingService implements IRatingService {
  RatingService() {
    _seed();
  }

  final List<Rating> _ratings = [];
  int _seq = 400;

  String _nextId() => 'rating-${++_seq}';

  void _seed() {
    final now = DateTime.now();
    const tutor = 'tutor-jane';
    for (final (i, stars) in [5, 4, 5, 5, 3, 4].indexed) {
      _ratings.add(
        Rating(
          id: _nextId(),
          targetType: RatingTarget.classSession,
          targetId: 'sess-00${i + 1}',
          tutorId: tutor,
          stars: stars,
          comment: null,
          raterRole: UserRole.student,
          createdAt: now.subtract(Duration(days: i + 1)),
        ),
      );
    }
  }

  RatingSummary _summarise(Iterable<Rating> ratings) {
    final list = ratings.toList();
    final distribution = List<int>.filled(5, 0);
    for (final r in list) {
      final index = (r.stars - 1).clamp(0, 4);
      distribution[index]++;
    }
    final total = list.fold<int>(0, (sum, r) => sum + r.stars);
    return RatingSummary(
      average: list.isEmpty ? 0 : total / list.length,
      count: list.length,
      distribution: distribution,
    );
  }

  @override
  Future<Rating> submitRating(Session session, Rating rating) async {
    final stored = rating.id.isEmpty
        ? rating.copyWith(
            id: _nextId(),
            createdAt: DateTime.now(),
            stars: rating.stars.clamp(1, 5),
          )
        : rating;
    _ratings.add(stored);
    return stored;
  }

  @override
  Future<RatingSummary> getTutorRatings(
    Session session,
    String tutorId,
  ) async {
    return _summarise(_ratings.where((r) => r.tutorId == tutorId));
  }

  @override
  Future<RatingSummary> getClassRatings(
    Session session,
    String sessionId,
  ) async {
    return _summarise(_ratings.where((r) => r.targetId == sessionId));
  }
}
