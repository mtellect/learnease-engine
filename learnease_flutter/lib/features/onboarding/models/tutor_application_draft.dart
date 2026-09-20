import 'package:freezed_annotation/freezed_annotation.dart';

part 'tutor_application_draft.freezed.dart';

/// Tutor join application draft — carried through the 5-step wizard.
///
/// Distinct from the server-owned TutorApplication (an approval-queue record)
/// to avoid a name clash in the generated client.
@freezed
abstract class TutorApplicationDraft with _$TutorApplicationDraft {
  const factory TutorApplicationDraft({
    String? fullName,
    String? phone,
    String? email,
    @Default([]) List<String> subjectCodes,
    @Default([]) List<String> availableSlots,
    @Default(false) bool kycSubmitted,
  }) = _TutorApplicationDraft;
}

extension TutorApplicationDraftX on TutorApplicationDraft {
  bool get canAdvanceSubjects =>
      fullName != null && phone != null && email != null;

  bool get canAdvanceAvailability => subjectCodes.isNotEmpty;

  bool get canAdvanceKyc => availableSlots.isNotEmpty;

  bool get isComplete => canAdvanceKyc && kycSubmitted;
}
