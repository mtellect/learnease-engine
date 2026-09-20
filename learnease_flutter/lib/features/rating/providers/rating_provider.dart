import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_rating_service.dart';
import 'rating_provider_state.dart';

export 'rating_provider_state.dart';

/// Class & cycle ratings (POC ch.7.2): submit + aggregates (raters hidden).
///
/// dey_chop provider convention: ValueNotifier + freezed state.
class RatingProvider extends SafeValueNotifier<RatingProviderState> {
  final IRatingService _service;

  RatingProvider(this._service) : super(const RatingProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  RatingSummary? get tutorSummary => value.tutorSummary;
  RatingSummary? get classSummary => value.classSummary;

  void _update(RatingProviderState Function(RatingProviderState) cb) =>
      update(cb);

  Future<void> loadTutorRatings(String tutorId) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final summary = await _service.getTutorRatings(tutorId);
      _update((s) => s.copyWith(tutorSummary: summary, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> loadClassRatings(String sessionId) async {
    try {
      final summary = await _service.getClassRatings(sessionId);
      _update((s) => s.copyWith(classSummary: summary));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
    }
  }

  Future<void> submit({
    required RatingTarget targetType,
    required String targetId,
    required String tutorId,
    required int stars,
    String? comment,
    UserRole raterRole = UserRole.student,
  }) async {
    await _service.submitRating(
      Rating(
        id: '',
        targetType: targetType,
        targetId: targetId,
        tutorId: tutorId,
        stars: stars,
        comment: comment,
        raterRole: raterRole,
        createdAt: DateTime.now(),
      ),
    );
  }
}
