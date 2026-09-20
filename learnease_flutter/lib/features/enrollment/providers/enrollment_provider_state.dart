import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'enrollment_provider_state.freezed.dart';

@freezed
abstract class EnrollmentProviderState with _$EnrollmentProviderState {
  const factory EnrollmentProviderState({
    @Default(false) bool loading,
    String? error,
    // Agent console list
    @Default([]) List<Enrollment> enrollments,
    @Default(false) bool enrollmentsHasMore,
    EnrollmentStatus? statusFilter,
    // Child cycles (parent/student view)
    @Default([]) List<Cycle> childCycles,
    // Cycle detail
    Cycle? cycle,
    @Default([]) List<SessionAttendance> attendance,
    // Reschedule flow (ch.4.5)
    RescheduleRequest? rescheduleRequest,
    // Step-3 offer
    EnrollmentOffer? offer,
  }) = _EnrollmentProviderState;
}
