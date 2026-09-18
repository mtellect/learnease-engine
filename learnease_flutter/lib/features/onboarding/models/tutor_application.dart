import 'package:freezed_annotation/freezed_annotation.dart';

part 'tutor_application.freezed.dart';

/// Tutor join application — carried through the 5-step wizard.
@freezed
abstract class TutorApplication with _$TutorApplication {
  const factory TutorApplication({
    String? fullName,
    String? phone,
    String? email,
    @Default([]) List<String> subjectCodes,
    @Default([]) List<String> availableSlots,
    @Default(false) bool kycSubmitted,
  }) = _TutorApplication;
}

extension TutorApplicationX on TutorApplication {
  bool get canAdvanceSubjects =>
      fullName != null && phone != null && email != null;

  bool get canAdvanceAvailability => subjectCodes.isNotEmpty;

  bool get canAdvanceKyc => availableSlots.isNotEmpty;

  bool get isComplete =>
      canAdvanceKyc && kycSubmitted;
}
