import 'package:freezed_annotation/freezed_annotation.dart';

part 'agent_application.freezed.dart';

/// Agent join application — carried through the 5-step wizard.
@freezed
abstract class AgentApplication with _$AgentApplication {
  const factory AgentApplication({
    String? academyName,
    String? description,
    String? phone,
    String? email,
    @Default([]) List<String> subjectCodes,
    String? seatTier,
  }) = _AgentApplication;
}

extension AgentApplicationX on AgentApplication {
  bool get canAdvanceContact =>
      academyName != null && academyName!.isNotEmpty;

  bool get canAdvanceSubjects =>
      canAdvanceContact && phone != null && email != null;

  bool get canAdvanceSeat => subjectCodes.isNotEmpty;

  bool get isComplete => canAdvanceSeat && seatTier != null;
}
