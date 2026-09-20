import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'tutor_home_state.freezed.dart';

@freezed
abstract class TutorHomeState with _$TutorHomeState {
  const factory TutorHomeState({
    @Default(false) bool loading,
    String? error,
    @Default([]) List<ClassSession> sessions,
    @Default([]) List<TakeHome> takeHomes,
    @Default([]) List<TutorStudent> students,
    Wallet? wallet,
  }) = _TutorHomeState;
}
