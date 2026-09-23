import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for KYC pipeline (POC ch.14.1).
///
/// The endpoint delegates to [IKycService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given KYC endpoint', (sessionBuilder, endpoints) {
    test('submitKyc creates a pending submission', () async {
      final submission = await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-alice',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/alice/passport.jpg',
        'https://storage.learnease.dev/kyc/alice/selfie.jpg',
      );

      expect(submission.id, isNotEmpty);
      expect(submission.userId, 'tutor-alice');
      expect(submission.role, UserRole.tutor);
      expect(submission.documentType, 'passport');
      expect(submission.documentUrl, contains('passport.jpg'));
      expect(submission.selfieUrl, contains('selfie.jpg'));
      expect(submission.status, KycStatus.pending);
      expect(submission.expiresAt, isNotNull);
    });

    test('getStatus returns the latest submission', () async {
      await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-bob',
        UserRole.tutor,
        'drivers_license',
        'https://storage.learnease.dev/kyc/bob/license.jpg',
        'https://storage.learnease.dev/kyc/bob/selfie.jpg',
      );

      final status = await endpoints.kyc.getStatus(
        sessionBuilder,
        'tutor-bob',
      );

      expect(status, isNotNull);
      expect(status!.userId, 'tutor-bob');
      expect(status.status, KycStatus.pending);
    });

    test('verifyKyc flips status to verified', () async {
      final submission = await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-carol',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/carol/passport.jpg',
        'https://storage.learnease.dev/kyc/carol/selfie.jpg',
      );

      final verified = await endpoints.kyc.verifyKyc(
        sessionBuilder,
        submission.id,
        true,
        vendorRef: 'vendor-ref-001',
      );

      expect(verified.status, KycStatus.verified);
      expect(verified.vendorRef, 'vendor-ref-001');
      expect(verified.reviewedAt, isNotNull);
    });

    test('verifyKyc flips status to failed', () async {
      final submission = await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-dave',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/dave/passport.jpg',
        'https://storage.learnease.dev/kyc/dave/selfie.jpg',
      );

      final failed = await endpoints.kyc.verifyKyc(
        sessionBuilder,
        submission.id,
        false,
      );

      expect(failed.status, KycStatus.failed);
      expect(failed.reviewedAt, isNotNull);
    });

    test('captureBank validates name-match', () async {
      final bank = await endpoints.kyc.captureBank(
        sessionBuilder,
        'tutor-alice',
        'Chase',
        '123456789',
        'Alice Johnson',
        'Alice Johnson',
      );

      expect(bank.id, isNotEmpty);
      expect(bank.userId, 'tutor-alice');
      expect(bank.bankName, 'Chase');
      expect(bank.holderNameMatchesId, isTrue);
    });

    test('captureBank detects name mismatch', () async {
      final bank = await endpoints.kyc.captureBank(
        sessionBuilder,
        'tutor-bob',
        'Wells Fargo',
        '987654321',
        'Robert Smith',
        'Bob Smith',
      );

      expect(bank.holderNameMatchesId, isFalse);
    });

    test('isKycValid returns true for verified non-expired KYC', () async {
      final submission = await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-eve',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/eve/passport.jpg',
        'https://storage.learnease.dev/kyc/eve/selfie.jpg',
      );

      await endpoints.kyc.verifyKyc(
        sessionBuilder,
        submission.id,
        true,
      );

      final valid = await endpoints.kyc.isKycValid(
        sessionBuilder,
        'tutor-eve',
      );

      expect(valid, isTrue);
    });

    test('isKycValid returns false for pending KYC', () async {
      await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-frank',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/frank/passport.jpg',
        'https://storage.learnease.dev/kyc/frank/selfie.jpg',
      );

      final valid = await endpoints.kyc.isKycValid(
        sessionBuilder,
        'tutor-frank',
      );

      expect(valid, isFalse);
    });

    test('complianceLog records KYC events', () async {
      final submission = await endpoints.kyc.submitKyc(
        sessionBuilder,
        'tutor-grace',
        UserRole.tutor,
        'passport',
        'https://storage.learnease.dev/kyc/grace/passport.jpg',
        'https://storage.learnease.dev/kyc/grace/selfie.jpg',
      );

      await endpoints.kyc.verifyKyc(
        sessionBuilder,
        submission.id,
        true,
      );

      await endpoints.kyc.captureBank(
        sessionBuilder,
        'tutor-grace',
        'Chase',
        '111222333',
        'Grace Lee',
        'Grace Lee',
      );

      final log = await endpoints.kyc.complianceLog(
        sessionBuilder,
        userId: 'tutor-grace',
        limit: 50,
      );

      expect(log.length, greaterThanOrEqualTo(3));
      expect(log.map((e) => e.action), contains('kyc.submit'));
      expect(log.map((e) => e.action), contains('kyc.verified'));
      expect(log.map((e) => e.action), contains('kyc.bank_capture'));
    });
  });
}
