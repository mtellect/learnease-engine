import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'assessment_provider_state.freezed.dart';

@freezed
abstract class AssessmentProviderState with _$AssessmentProviderState {
  const factory AssessmentProviderState({
    @Default(false) bool loading,
    String? error,
    TakeHomeDetail? detail,
    TakeHomeSubmission? submission,
    CycleProgress? progress,
    String? selectedTakeHomeId,
  }) = _AssessmentProviderState;
}
