import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'tutor_management_provider_state.freezed.dart';

@freezed
abstract class TutorManagementProviderState
    with _$TutorManagementProviderState {
  const factory TutorManagementProviderState({
    @Default(false) bool loading,
    String? error,
    // Agent approval queue
    @Default([]) List<TutorApplication> applications,
    // Tutor assignment offers
    @Default([]) List<TutorOffer> offers,
    // Tutor earnings / PND
    TutorEarningsSummary? earnings,
    WithdrawalResult? withdrawal,
  }) = _TutorManagementProviderState;
}
