import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/tutor_application_draft.dart';

part 'tutor_wizard_provider_state.freezed.dart';

@freezed
abstract class TutorWizardProviderState with _$TutorWizardProviderState {
  const factory TutorWizardProviderState({
    @Default(false) bool loading,
    String? error,
    @Default([]) List<TutorSubjectOption> subjects,
    @Default([]) List<TutorSlotOption> slots,
    TutorApplicationResult? result,
    @Default(TutorApplicationDraft()) TutorApplicationDraft application,
  }) = _TutorWizardProviderState;
}
