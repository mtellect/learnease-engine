/// In-progress demo booking carried screen-to-screen through the
/// Step-1 wizard, replacing individually threaded route args.
///
/// Every field starts null; each step fills its own and guards on the
/// previous step's presence, so deep entry into a later step with an
/// incomplete draft is a programming error, not a runtime surprise.
class DemoDraft {
  final String? wardId;
  final String? wardName;
  final String? subjectCode;
  final String? subjectName;
  final String? tutorId;
  final String? tutorName;
  final String? slotId;
  final String? slotLabel;

  const DemoDraft({
    this.wardId,
    this.wardName,
    this.subjectCode,
    this.subjectName,
    this.tutorId,
    this.tutorName,
    this.slotId,
    this.slotLabel,
  });

  DemoDraft copyWith({
    String? wardId,
    String? wardName,
    String? subjectCode,
    String? subjectName,
    String? tutorId,
    String? tutorName,
    String? slotId,
    String? slotLabel,
  }) {
    return DemoDraft(
      wardId: wardId ?? this.wardId,
      wardName: wardName ?? this.wardName,
      subjectCode: subjectCode ?? this.subjectCode,
      subjectName: subjectName ?? this.subjectName,
      tutorId: tutorId ?? this.tutorId,
      tutorName: tutorName ?? this.tutorName,
      slotId: slotId ?? this.slotId,
      slotLabel: slotLabel ?? this.slotLabel,
    );
  }

  /// Child + subject chosen — may pick a tutor.
  bool get canPickTutor => wardId != null && subjectCode != null;

  /// Tutor chosen — may pick a slot.
  bool get canPickSlot => canPickTutor && tutorId != null;

  /// Slot chosen — may confirm the booking.
  bool get canConfirm =>
      canPickSlot && slotId != null && wardName != null && tutorName != null;
}
