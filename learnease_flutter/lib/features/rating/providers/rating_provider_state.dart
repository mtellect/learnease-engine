import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'rating_provider_state.freezed.dart';

@freezed
abstract class RatingProviderState with _$RatingProviderState {
  const factory RatingProviderState({
    @Default(false) bool loading,
    String? error,
    RatingSummary? tutorSummary,
    RatingSummary? classSummary,
  }) = _RatingProviderState;
}
