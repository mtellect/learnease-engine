import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/demo_draft.dart';

part 'demo_wizard_provider_state.freezed.dart';

/// Full Step-1 wizard state (dey_chop `*_provider_state` convention).
/// Owned by [DemoWizardProvider]; widgets read it, never the service.
@freezed
abstract class DemoWizardProviderState with _$DemoWizardProviderState {
  const factory DemoWizardProviderState({
    @Default(false) bool loading,
    String? error,
    @Default([]) List<DemoWard> wards,
    @Default([]) List<DemoSubject> subjects,
    @Default([]) List<DemoTutor> tutors,
    @Default([]) List<DemoSlot> slots,
    DemoBooking? booking,
    DemoAssessmentView? assessment,
    @Default(DemoDraft()) DemoDraft draft,
  }) = _DemoWizardProviderState;
}

extension DemoWizardProviderStateX on DemoWizardProviderState {
  bool get hasBooking => booking != null;
  bool get hasAssessment => assessment != null;
}
