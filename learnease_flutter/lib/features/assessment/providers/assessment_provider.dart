import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_assessment_service.dart';
import 'assessment_provider_state.dart';

export 'assessment_provider_state.dart';

/// Take-home detail/submission and cycle progress (POC ch.7.1 / 7.3).
///
/// dey_chop provider convention: ValueNotifier + freezed state.
class AssessmentProvider extends SafeValueNotifier<AssessmentProviderState> {
  final IAssessmentService _service;

  AssessmentProvider(this._service) : super(const AssessmentProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  TakeHomeDetail? get detail => value.detail;
  TakeHomeSubmission? get submission => value.submission;
  CycleProgress? get progress => value.progress;
  String? get selectedTakeHomeId => value.selectedTakeHomeId;

  /// Selects the take-home shown by the homework shell's detail tab.
  void selectTakeHome(String id) =>
      _update((s) => s.copyWith(selectedTakeHomeId: id));

  void _update(AssessmentProviderState Function(AssessmentProviderState) cb) =>
      update(cb);

  Future<void> loadDetail(String takeHomeId) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final detail = await _service.getTakeHomeDetail(takeHomeId);
      _update(
        (s) => s.copyWith(
          detail: detail,
          submission: detail.submission,
          loading: false,
        ),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> submitTakeHome(
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  ) async {
    final submission = await _service.submitTakeHome(
      takeHomeId,
      answers,
      uploadRef,
    );
    _update((s) => s.copyWith(submission: submission));
  }

  Future<void> gradeTakeHome(
    String takeHomeId,
    int grade,
    String feedback,
  ) async {
    await _service.gradeTakeHome(takeHomeId, grade, feedback);
  }

  Future<void> loadProgress(String cycleId) async {
    try {
      final progress = await _service.getCycleProgress(cycleId);
      _update((s) => s.copyWith(progress: progress));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
    }
  }
}
