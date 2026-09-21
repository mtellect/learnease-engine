import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/ledger/services/i_ledger_service.dart';
import 'package:learnease_server/src/features/notification/services/i_notification_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_tutor_management_service.dart';

/// Tutor management service (POC ch.5): canned, in-memory data so the
/// approval / offers / PND / replacement journeys are clickable end-to-end.
///
/// State is held per server instance (mock); persisted logic replaces these
/// bodies WITHOUT changing the signatures.
class TutorManagementService implements ITutorManagementService {
  TutorManagementService(this._ledger, this._notifications) {
    _seed();
  }

  final ILedgerService _ledger;
  final INotificationService _notifications;

  final List<TutorApplication> _applications = [];
  final List<TutorOffer> _offers = [];
  final List<TutorEarning> _earnings = [];
  int _seq = 200;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  void _seed() {
    final now = DateTime.now();

    _applications.addAll([
      TutorApplication(
        id: 'tut-app-001',
        fullName: 'Jane Doe',
        email: 'jane@example.com',
        phone: '+2340000000001',
        subjectCodes: ['maths', 'science'],
        kycStatus: KycStatus.verified,
        status: ApplicationStatus.pending,
        demoEligible: false,
        submittedAt: now.subtract(const Duration(days: 1)),
      ),
      TutorApplication(
        id: 'tut-app-002',
        fullName: 'David Okoro',
        email: 'david@example.com',
        phone: '+2340000000002',
        subjectCodes: ['english'],
        kycStatus: KycStatus.pending,
        status: ApplicationStatus.pending,
        demoEligible: false,
        submittedAt: now.subtract(const Duration(hours: 5)),
      ),
      TutorApplication(
        id: 'tut-app-003',
        fullName: 'Grace Adeyemi',
        email: 'grace@example.com',
        phone: '+2340000000003',
        subjectCodes: ['maths'],
        kycStatus: KycStatus.verified,
        status: ApplicationStatus.approved,
        demoEligible: true,
        submittedAt: now.subtract(const Duration(days: 10)),
      ),
    ]);

    _offers.addAll([
      TutorOffer(
        id: 'offer-t-001',
        tutorId: 'tutor-jane',
        tutorName: 'Jane',
        studentName: 'Emily Johnson',
        subject: 'Advanced Mathematics',
        agentId: 'agent-bright',
        agentName: 'Bright Academy',
        rate: 3500,
        proposedStart: now.add(const Duration(days: 1, hours: 15)),
        expiresAt: now.add(const Duration(hours: 12)),
        status: OfferStatus.pending,
      ),
      TutorOffer(
        id: 'offer-t-002',
        tutorId: 'tutor-jane',
        tutorName: 'Jane',
        studentName: 'Chidi Nwosu',
        subject: 'Science',
        agentId: 'house',
        agentName: 'Learnease Academy',
        rate: 3000,
        proposedStart: now.add(const Duration(days: 2, hours: 16)),
        expiresAt: now.add(const Duration(hours: 4)),
        status: OfferStatus.pending,
      ),
    ]);

    _earnings.addAll([
      TutorEarning(
        id: 'earn-001',
        sessionId: 'sess-001',
        subject: 'Mathematics',
        studentName: 'Kid 1',
        date: now.subtract(const Duration(days: 6)),
        amount: 3000,
        state: PndState.posted,
      ),
      TutorEarning(
        id: 'earn-002',
        sessionId: 'sess-002',
        subject: 'Mathematics',
        studentName: 'Kid 1',
        date: now.subtract(const Duration(days: 4)),
        amount: 3000,
        state: PndState.posted,
      ),
      TutorEarning(
        id: 'earn-003',
        sessionId: 'sess-003',
        subject: 'English',
        studentName: 'Kid 1',
        date: now.subtract(const Duration(days: 2)),
        amount: 3000,
        state: PndState.releasable,
      ),
      TutorEarning(
        id: 'earn-004',
        sessionId: 'sess-000',
        subject: 'Mathematics',
        studentName: 'Kid 2',
        date: now.subtract(const Duration(days: 30)),
        amount: 3000,
        state: PndState.withdrawable,
      ),
    ]);
  }

  double _sum(PndState state) => _earnings
      .where((e) => e.state == state)
      .fold(0, (sum, e) => sum + e.amount);

  @override
  Future<List<TutorApplication>> listApplications(
    Session session, {
    String? status,
  }) async {
    if (status == null || status.isEmpty) return List.of(_applications);
    return _applications.where((a) => a.status.name == status).toList();
  }

  @override
  Future<TutorApplication> approveApplication(
    Session session,
    String id,
  ) async {
    final index = _applications.indexWhere((a) => a.id == id);
    if (index < 0) throw Exception('Application $id not found.');
    final updated = _applications[index].copyWith(
      status: ApplicationStatus.approved,
      demoEligible: _applications[index].kycStatus == KycStatus.verified,
    );
    _applications[index] = updated;
    return updated;
  }

  @override
  Future<TutorApplication> rejectApplication(
    Session session,
    String id,
  ) async {
    final index = _applications.indexWhere((a) => a.id == id);
    if (index < 0) throw Exception('Application $id not found.');
    final updated = _applications[index].copyWith(
      status: ApplicationStatus.rejected,
      demoEligible: false,
    );
    _applications[index] = updated;
    return updated;
  }

  @override
  Future<List<TutorOffer>> listOffers(Session session, String tutorId) async {
    return _offers
        .where((o) => o.tutorId == tutorId && o.status == OfferStatus.pending)
        .toList();
  }

  @override
  Future<TutorOffer> acceptOffer(Session session, String offerId) async {
    final index = _offers.indexWhere((o) => o.id == offerId);
    if (index < 0) throw Exception('Offer $offerId not found.');
    final updated = _offers[index].copyWith(status: OfferStatus.accepted);
    _offers[index] = updated;
    return updated;
  }

  @override
  Future<TutorOffer> declineOffer(Session session, String offerId) async {
    final index = _offers.indexWhere((o) => o.id == offerId);
    if (index < 0) throw Exception('Offer $offerId not found.');
    final updated = _offers[index].copyWith(status: OfferStatus.declined);
    _offers[index] = updated;
    return updated;
  }

  @override
  Future<TutorEarningsSummary> getEarnings(
    Session session,
    String tutorId,
  ) async {
    final total = _earnings.fold<double>(0, (sum, e) => sum + e.amount);
    final withdrawable = _sum(PndState.withdrawable);
    return TutorEarningsSummary(
      wallet: Wallet(
        balance: withdrawable,
        recentTransactions: _earnings
            .map(
              (e) => WalletTransaction(
                id: e.id,
                description: '${e.subject} · ${e.studentName}',
                amount: e.amount,
                type: TransactionType.credit,
                date: e.date,
              ),
            )
            .toList(),
      ),
      totalEarned: total,
      thisMonth: total,
      pndLocked: _sum(PndState.posted),
      pndReleasable: _sum(PndState.releasable),
      pndWithdrawable: withdrawable,
      entries: List.of(_earnings),
    );
  }

  @override
  Future<WithdrawalResult> requestWithdrawal(
    Session session,
    String tutorId,
    double amount,
  ) async {
    final withdrawable = _sum(PndState.withdrawable);
    final (status, message) = amount <= 0
        ? (
            WithdrawalStatus.underReview,
            'Enter an amount greater than zero.',
          )
        : amount > withdrawable
        ? (
            WithdrawalStatus.awaitingFunds,
            'Only ₦${withdrawable.toStringAsFixed(0)} is withdrawable right now.',
          )
        : (
            WithdrawalStatus.autoApproved,
            'Withdrawal approved and sent to your bank.',
          );
    if (status == WithdrawalStatus.autoApproved) {
      // Money actually leaves the tutor wallet for the gateway (ch.8.1).
      await _ledger.withdraw(session, 'acct-$tutorId', amount);
    }
    // Transactional receipt for the tutor (ch.10.1: unmutable).
    await _notifications.send(
      session,
      'withdrawal',
      tutorId,
      'Withdrawal ${status.name}',
      message,
      transactional: true,
    );
    return WithdrawalResult(
      id: _nextId('wd'),
      amount: amount,
      status: status,
      message: message,
    );
  }

  @override
  Future<SubjectLine> reassignTutor(
    Session session,
    String subjectLineId,
    String tutorId,
    String tutorName,
  ) async {
    // POC mock: returns the reassigned line. The cycle aggregate owns the
    // persisted line, so persistence wires this through the enrollment
    // service without changing the signature.
    return SubjectLine(
      id: subjectLineId,
      cycleId: '',
      subject: '',
      tutorId: tutorId,
      tutorName: tutorName,
      daysPerWeek: 0,
      sessionCount: 0,
      tutorRate: 0,
      parentPrice: 0,
    );
  }
}
