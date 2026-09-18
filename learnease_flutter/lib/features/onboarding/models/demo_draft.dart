import 'package:freezed_annotation/freezed_annotation.dart';

part 'demo_draft.freezed.dart';

/// In-progress demo booking carried screen-to-screen through the
/// Step-1 wizard (freezed value model).
///
/// Every field starts null; each step fills its own. Step guards live in
/// [DemoDraftX] so deep entry into a later step with an incomplete draft
/// is a programming error, not a runtime surprise.
@freezed
abstract class DemoDraft with _$DemoDraft {
  const factory DemoDraft({
    String? wardId,
    String? wardName,
    String? subjectCode,
    String? subjectName,
    String? tutorId,
    String? tutorName,
    String? slotId,
    String? slotLabel,
  }) = _DemoDraft;
}

extension DemoDraftX on DemoDraft {
  /// Child + subject chosen — may pick a tutor.
  bool get canPickTutor => wardId != null && subjectCode != null;

  /// Tutor chosen — may pick a slot.
  bool get canPickSlot => canPickTutor && tutorId != null;

  /// Slot chosen — may confirm the booking.
  bool get canConfirm =>
      canPickSlot && slotId != null && wardName != null && tutorName != null;
}
