import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'agent_home_state.freezed.dart';

@freezed
abstract class AgentHomeState with _$AgentHomeState {
  const factory AgentHomeState({
    @Default(false) bool loading,
    String? error,
    String? search,
    @Default([]) List<TutorStudent> tutors,
  }) = _AgentHomeState;
}
