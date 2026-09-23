import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/kyc/services/i_kyc_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

/// KYC pipeline endpoint (POC ch.14.1).
///
/// Handles document submission, vendor verification stub, bank capture
/// with name-match, and compliance log reads.
class KycEndpoint extends Endpoint {
  IKycService get _service => GetIt.instance<IKycService>();

  /// Submit KYC documents (ID + selfie).
  Future<KycSubmission> submitKyc(
    Session session,
    String userId,
    UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  ) => _service.submitKyc(
    session,
    userId,
    role,
    documentType,
    documentUrl,
    selfieUrl,
  );

  /// Check KYC status for a user.
  Future<KycSubmission?> getStatus(Session session, String userId) =>
      _service.getKycStatus(session, userId);

  /// Simulate vendor verification (POC stub).
  Future<KycSubmission> verifyKyc(
    Session session,
    String submissionId,
    bool passed, {
    String? vendorRef,
  }) => _service.verifyKyc(session, submissionId, passed, vendorRef: vendorRef);

  /// Capture bank details with name-match validation.
  Future<BankDetails> captureBank(
    Session session,
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  ) => _service.captureBank(
    session,
    userId,
    bankName,
    accountNumber,
    holderName,
    verifiedFullName,
  );

  /// Get bank details for a user.
  Future<BankDetails?> getBankDetails(Session session, String userId) =>
      _service.getBankDetails(session, userId);

  /// Check if KYC is valid (not expired).
  Future<bool> isKycValid(Session session, String userId) =>
      _service.isKycValid(session, userId);

  /// Read compliance log entries.
  Future<List<ComplianceLogEntry>> complianceLog(
    Session session, {
    String? userId,
    int limit = 50,
  }) => _service.complianceLog(session, userId: userId, limit: limit);
}
