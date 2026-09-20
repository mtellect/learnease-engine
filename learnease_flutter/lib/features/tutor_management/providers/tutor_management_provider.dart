import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_tutor_management_service.dart';
import 'tutor_management_provider_state.dart';

export 'tutor_management_provider_state.dart';

/// Tutor management data: approval queue, assignment offers, PND earnings.
///
/// dey_chop provider convention: ValueNotifier + freezed state.
class TutorManagementProvider
    extends SafeValueNotifier<TutorManagementProviderState> {
  final ITutorManagementService _service;

  TutorManagementProvider(this._service)
    : super(const TutorManagementProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<TutorApplication> get applications => value.applications;
  List<TutorOffer> get offers => value.offers;
  TutorEarningsSummary? get earnings => value.earnings;
  WithdrawalResult? get withdrawal => value.withdrawal;

  void _update(
    TutorManagementProviderState Function(TutorManagementProviderState) cb,
  ) => update(cb);

  // ── Approval queue (5.1) ─────────────────────────────────────────

  Future<void> loadApplications({String? status}) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final applications = await _service.listApplications(status: status);
      _update((s) => s.copyWith(applications: applications, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> approveApplication(String id) async {
    await _service.approveApplication(id);
    await loadApplications();
  }

  Future<void> rejectApplication(String id) async {
    await _service.rejectApplication(id);
    await loadApplications();
  }

  // ── Assignment offers (5.2/5.3) ──────────────────────────────────

  Future<void> loadOffers(String tutorId) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final offers = await _service.listOffers(tutorId);
      _update((s) => s.copyWith(offers: offers, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> acceptOffer(String offerId) async {
    await _service.acceptOffer(offerId);
    _update(
      (s) => s.copyWith(
        offers: s.offers.where((o) => o.id != offerId).toList(),
      ),
    );
  }

  Future<void> declineOffer(String offerId) async {
    await _service.declineOffer(offerId);
    _update(
      (s) => s.copyWith(
        offers: s.offers.where((o) => o.id != offerId).toList(),
      ),
    );
  }

  // ── Earnings / PND (5.4) ─────────────────────────────────────────

  Future<void> loadEarnings(String tutorId) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final earnings = await _service.getEarnings(tutorId);
      _update((s) => s.copyWith(earnings: earnings, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> requestWithdrawal(String tutorId, double amount) async {
    final result = await _service.requestWithdrawal(tutorId, amount);
    _update((s) => s.copyWith(withdrawal: result));
    await loadEarnings(tutorId);
  }

  // ── Replacement (5.5) ────────────────────────────────────────────

  /// Reassigns a subject line to a replacement tutor (history preserved).
  Future<SubjectLine> reassignTutor(
    String subjectLineId,
    String tutorId,
    String tutorName,
  ) => _service.reassignTutor(subjectLineId, tutorId, tutorName);
}
