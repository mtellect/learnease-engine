import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_enrollment_service.dart';
import 'enrollment_provider_state.dart';

export 'enrollment_provider_state.dart';

/// Cycles & enrollment data: agent console list, cycle detail + offer accept.
///
/// dey_chop provider convention: ValueNotifier + freezed state.
class EnrollmentProvider extends SafeValueNotifier<EnrollmentProviderState> {
  final IEnrollmentService _service;

  EnrollmentProvider(this._service) : super(const EnrollmentProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<Enrollment> get enrollments => value.enrollments;
  bool get enrollmentsHasMore => value.enrollmentsHasMore;
  EnrollmentStatus? get statusFilter => value.statusFilter;
  List<Cycle> get childCycles => value.childCycles;
  Cycle? get cycle => value.cycle;
  List<SessionAttendance> get attendance => value.attendance;
  RescheduleRequest? get rescheduleRequest => value.rescheduleRequest;
  EnrollmentOffer? get offer => value.offer;

  void _update(EnrollmentProviderState Function(EnrollmentProviderState) cb) =>
      update(cb);

  // ── Agent console ────────────────────────────────────────────────

  Future<void> loadEnrollments({
    EnrollmentStatus? status,
    bool more = false,
  }) async {
    final filter = status ?? value.statusFilter;
    _update(
      (s) => s.copyWith(loading: true, error: null, statusFilter: filter),
    );
    try {
      final res = await _service.listEnrollments(
        status: filter?.name,
        pageNo: more ? (value.enrollments.length ~/ 20) + 1 : 1,
      );
      final items = more ? [...value.enrollments, ...res.items] : res.items;
      _update(
        (s) => s.copyWith(
          enrollments: items,
          enrollmentsHasMore: res.hasMore,
          loading: false,
        ),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> setStatusFilter(EnrollmentStatus? status) async {
    _update((s) => s.copyWith(statusFilter: status, enrollments: const []));
    await loadEnrollments(status: status);
  }

  Future<void> loadMoreEnrollments() async {
    if (!value.enrollmentsHasMore) return;
    await loadEnrollments(more: true);
  }

  // ── Child cycles (parent/student view) ───────────────────────────

  Future<void> loadChildCycles(String childId) async {
    try {
      final cycles = await _service.listChildCycles(childId);
      _update((s) => s.copyWith(childCycles: cycles));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
    }
  }

  // ── Cycle detail ─────────────────────────────────────────────────

  Future<void> loadCycle(String id) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final cycle = await _service.getCycle(id);
      final attendance = await _service.listAttendance(id);
      _update(
        (s) => s.copyWith(
          cycle: cycle,
          attendance: attendance,
          loading: false,
        ),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> requestRetake() async {
    final id = value.cycle?.id;
    if (id == null) return;
    final cycle = await _service.requestRetake(id);
    _update((s) => s.copyWith(cycle: cycle));
  }

  Future<void> approveRetake() async {
    final id = value.cycle?.id;
    if (id == null) return;
    final cycle = await _service.approveRetake(id);
    _update((s) => s.copyWith(cycle: cycle));
  }

  Future<void> completeCycle() async {
    final id = value.cycle?.id;
    if (id == null) return;
    final cycle = await _service.completeCycle(id);
    _update((s) => s.copyWith(cycle: cycle));
  }

  /// Adds a subject line, or throws `CycleLockedException` when the cycle is
  /// locked (ch.4.4). Callers surface the message.
  Future<void> attemptAddSubject(String subject) async {
    final id = value.cycle?.id;
    if (id == null) return;
    final cycle = await _service.attemptAddSubject(id, subject);
    _update((s) => s.copyWith(cycle: cycle));
  }

  /// Requests a reschedule and keeps it for agent approval (ch.4.5).
  Future<void> requestReschedule(RescheduleRequest request) async {
    final saved = await _service.requestReschedule(request);
    _update((s) => s.copyWith(rescheduleRequest: saved));
  }

  /// Approves the pending reschedule, if any (ch.4.5).
  Future<void> approveReschedule() async {
    final id = value.rescheduleRequest?.id;
    if (id == null) return;
    final saved = await _service.approveReschedule(id);
    _update((s) => s.copyWith(rescheduleRequest: saved));
  }

  // ── Step-3 offer ─────────────────────────────────────────────────

  Future<void> loadOffer(String offerId) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final offer = await _service.getOffer(offerId);
      _update((s) => s.copyWith(offer: offer, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<Enrollment> acceptOffer() async {
    final id = value.offer?.id;
    if (id == null) throw StateError('No offer loaded.');
    final enrollment = await _service.acceptOffer(id);
    return enrollment;
  }
}
