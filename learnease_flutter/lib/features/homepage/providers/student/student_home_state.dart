import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'student_home_state.freezed.dart';

@freezed
abstract class StudentHomeState with _$StudentHomeState {
  const factory StudentHomeState({
    @Default(false) bool loading,
    String? error,
    @Default([]) List<ClassSession> sessions,
    @Default([]) List<TakeHome> takeHomes,
  }) = _StudentHomeState;
}
