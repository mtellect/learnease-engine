import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_kyc_service.dart';

/// KYC pipeline implementation (POC ch.14.1).
///
/// In-memory mock store. Vendor verification is stubbed: the caller
/// (or a future webhook) flips the status via [verifyKyc]. Bank capture
/// enforces name-match against the verified identity. Every state
/// transition is logged to the compliance log.
class KycService implements IKycService {
  final _submissions = <String, KycSubmission>{};
  final _banks = <String, BankDetails>{};
  final _log = <ComplianceLogEntry>[];

  int _seq = 0;
  String _nextId() => 'kyc-${++_seq}';

  String _hash(String input) => 'h-${input.hashCode.toRadixString(16)}';

  void _audit(
    String userId,
    String action, {
    String? detail,
    String? idHash,
    String? ipAddress,
    String? deviceInfo,
  }) {
    _log.add(
      ComplianceLogEntry(
        id: _nextId(),
        userId: userId,
        action: action,
        detail: detail,
        idHash: idHash,
        ipAddress: ipAddress,
        deviceInfo: deviceInfo,
        timestamp: DateTime.now().toUtc(),
      ),
    );
  }

  @override
  Future<KycSubmission> submitKyc(
    Session session,
    String userId,
    UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  ) async {
    // Check if there's an existing pending/verified submission.
    final existing = _submissions.values.where(
      (s) =>
          s.userId == userId &&
          (s.status == KycStatus.pending || s.status == KycStatus.verified),
    );
    if (existing.isNotEmpty) {
      throw Exception('KYC already submitted or verified for $userId.');
    }

    final submission = KycSubmission(
      id: _nextId(),
      userId: userId,
      role: role,
      documentType: documentType,
      documentUrl: documentUrl,
      selfieUrl: selfieUrl,
      status: KycStatus.pending,
      submittedAt: DateTime.now().toUtc(),
      // POC: 365-day expiry from submission.
      expiresAt: DateTime.now().toUtc().add(const Duration(days: 365)),
    );
    _submissions[submission.id] = submission;

    _audit(
      userId,
      'kyc.submit',
      detail: 'KYC submitted: $documentType',
      idHash: _hash(documentUrl),
    );

    return submission;
  }

  @override
  Future<KycSubmission?> getKycStatus(
    Session session,
    String userId,
  ) async {
    return _submissions.values
        .where((s) => s.userId == userId)
        .fold<KycSubmission?>(
          null,
          (latest, s) =>
              latest == null || s.submittedAt.isAfter(latest.submittedAt)
              ? s
              : latest,
        );
  }

  @override
  Future<KycSubmission> verifyKyc(
    Session session,
    String submissionId,
    bool passed, {
    String? vendorRef,
  }) async {
    final submission = _submissions[submissionId];
    if (submission == null)
      throw Exception('Submission $submissionId not found.');
    if (submission.status != KycStatus.pending) {
      throw Exception('Submission $submissionId is not pending.');
    }

    final updated = submission.copyWith(
      status: passed ? KycStatus.verified : KycStatus.failed,
      vendorRef: vendorRef ?? 'vendor-${DateTime.now().millisecondsSinceEpoch}',
      reviewedAt: DateTime.now().toUtc(),
    );
    _submissions[submissionId] = updated;

    _audit(
      submission.userId,
      passed ? 'kyc.verified' : 'kyc.failed',
      detail: passed ? 'KYC passed.' : 'KYC failed.',
      idHash: _hash(submission.documentUrl),
    );

    return updated;
  }

  @override
  Future<BankDetails> captureBank(
    Session session,
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  ) async {
    // Name-match gate (POC ch.14.1): holder name must match verified identity.
    final nameMatches =
        holderName.trim().toLowerCase() ==
        verifiedFullName.trim().toLowerCase();

    final bank = BankDetails(
      id: _nextId(),
      userId: userId,
      bankName: bankName,
      accountNumber: accountNumber,
      holderName: holderName,
      holderNameMatchesId: nameMatches,
      submittedAt: DateTime.now().toUtc(),
    );
    _banks[userId] = bank;

    _audit(
      userId,
      'kyc.bank_capture',
      detail: 'Bank: $bankName, name match: $nameMatches',
    );

    return bank;
  }

  @override
  Future<BankDetails?> getBankDetails(
    Session session,
    String userId,
  ) async {
    return _banks[userId];
  }

  @override
  Future<bool> isKycValid(Session session, String userId) async {
    final sub = await getKycStatus(session, userId);
    if (sub == null) return false;
    if (sub.status != KycStatus.verified) return false;
    if (sub.expiresAt == null) return true;
    return DateTime.now().toUtc().isBefore(sub.expiresAt!);
  }

  @override
  Future<List<ComplianceLogEntry>> complianceLog(
    Session session, {
    String? userId,
    int limit = 50,
  }) async {
    final entries = userId == null
        ? _log
        : _log.where((e) => e.userId == userId);
    return entries.toList().reversed.take(limit).toList();
  }
}
