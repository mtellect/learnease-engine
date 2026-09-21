import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for tutor management (POC ch.5).
///
/// The endpoint delegates to [ITutorManagementService] via get_it, so tests
/// must register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given TutorManagement endpoint', (sessionBuilder, endpoints) {
    test('listApplications filters by status', () async {
      final all = await endpoints.tutorManagement.listApplications(
        sessionBuilder,
        status: null,
      );
      expect(all, isNotEmpty);

      final pending = await endpoints.tutorManagement.listApplications(
        sessionBuilder,
        status: 'pending',
      );
      expect(pending, isNotEmpty);
      expect(
        pending.every((a) => a.status == ApplicationStatus.pending),
        isTrue,
      );
      expect(pending.length, lessThanOrEqualTo(all.length));
    });

    test('approve gates demo eligibility on KYC', () async {
      final verified = await endpoints.tutorManagement.approveApplication(
        sessionBuilder,
        'tut-app-001',
      );
      expect(verified.status, ApplicationStatus.approved);
      expect(verified.demoEligible, isTrue);

      final unverified = await endpoints.tutorManagement.approveApplication(
        sessionBuilder,
        'tut-app-002',
      );
      expect(unverified.status, ApplicationStatus.approved);
      expect(unverified.demoEligible, isFalse);
    });

    test('reject marks the application rejected and ineligible', () async {
      final rejected = await endpoints.tutorManagement.rejectApplication(
        sessionBuilder,
        'tut-app-002',
      );
      expect(rejected.status, ApplicationStatus.rejected);
      expect(rejected.demoEligible, isFalse);
    });

    test('listOffers returns only the tutor\'s pending offers', () async {
      final offers = await endpoints.tutorManagement.listOffers(
        sessionBuilder,
        'tutor-jane',
      );
      expect(offers, isNotEmpty);
      expect(
        offers.every(
          (o) => o.tutorId == 'tutor-jane' && o.status == OfferStatus.pending,
        ),
        isTrue,
      );
    });

    test('accept and decline remove offers from the pending list', () async {
      final before = await endpoints.tutorManagement.listOffers(
        sessionBuilder,
        'tutor-jane',
      );

      final accepted = await endpoints.tutorManagement.acceptOffer(
        sessionBuilder,
        'offer-t-001',
      );
      expect(accepted.status, OfferStatus.accepted);

      final declined = await endpoints.tutorManagement.declineOffer(
        sessionBuilder,
        'offer-t-002',
      );
      expect(declined.status, OfferStatus.declined);

      final after = await endpoints.tutorManagement.listOffers(
        sessionBuilder,
        'tutor-jane',
      );
      expect(after.length, before.length - 2);
    });

    test('getEarnings splits PND and totals the accruals', () async {
      final summary = await endpoints.tutorManagement.getEarnings(
        sessionBuilder,
        'tutor-jane',
      );
      expect(summary.entries, isNotEmpty);
      expect(summary.pndWithdrawable, greaterThan(0));
      expect(
        summary.totalEarned,
        summary.pndLocked + summary.pndReleasable + summary.pndWithdrawable,
      );
      expect(summary.wallet.balance, summary.pndWithdrawable);
    });

    test(
      'requestWithdrawal auto-approves under the withdrawable balance',
      () async {
        final balanceBefore = await _ledgerBalance(
          endpoints,
          sessionBuilder,
          'acct-tutor-jane',
        );

        final ok = await endpoints.tutorManagement.requestWithdrawal(
          sessionBuilder,
          'tutor-jane',
          1000,
        );
        expect(ok.status, WithdrawalStatus.autoApproved);
        expect(ok.amount, 1000);

        // Auto-approval moves money tutor → gateway on the ledger (ch.8.1).
        final balanceAfter = await _ledgerBalance(
          endpoints,
          sessionBuilder,
          'acct-tutor-jane',
        );
        expect(
          balanceBefore - balanceAfter,
          closeTo(1000, 0.0001),
        );
        final summary = await endpoints.ledger.summary(
          sessionBuilder,
          limit: 20,
        );
        expect(
          summary.entries.any((e) => e.sourceTag == 'withdrawal'),
          isTrue,
        );

        final over = await endpoints.tutorManagement.requestWithdrawal(
          sessionBuilder,
          'tutor-jane',
          999999,
        );
        expect(over.status, WithdrawalStatus.awaitingFunds);
      },
    );

    test(
      'reassignTutor returns the line under the replacement tutor',
      () async {
        final line = await endpoints.tutorManagement.reassignTutor(
          sessionBuilder,
          'line-1',
          'tutor-grace',
          'Grace',
        );
        expect(line.id, 'line-1');
        expect(line.tutorId, 'tutor-grace');
        expect(line.tutorName, 'Grace');
      },
    );
  });
}

Future<double> _ledgerBalance(
  TestEndpoints endpoints,
  TestSessionBuilder sessionBuilder,
  String accountId,
) async {
  // Mirrors ledger_endpoint_test's helper for reading a projected balance.
  final summary = await endpoints.ledger.summary(sessionBuilder, limit: 50);
  return summary.balances.firstWhere((b) => b.account.id == accountId).balance;
}
