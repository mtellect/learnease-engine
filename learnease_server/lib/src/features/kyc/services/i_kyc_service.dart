import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// KYC pipeline contract (POC ch.14.1).
///
/// Handles document submission, vendor verification stub, bank capture
/// with name-match, and compliance logging for lawful-request readiness.
abstract class IKycService {
  /// Submit KYC documents (ID + selfie). Returns the submission record.
  Future<KycSubmission> submitKyc(
    Session session,
    String userId,
    UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  );

  /// Check KYC status for a user.
  Future<KycSubmission?> getKycStatus(Session session, String userId);

  /// Simulate vendor verification result (POC stub).
  /// In production this would be called by a webhook from the KYC vendor.
  Future<KycSubmission> verifyKyc(
    Session session,
    String submissionId,
    bool passed, {
    String? vendorRef,
  });

  /// Capture bank details. Validates holder name matches verified identity.
  Future<BankDetails> captureBank(
    Session session,
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  );

  /// Get bank details for a user.
  Future<BankDetails?> getBankDetails(Session session, String userId);

  /// Re-verification gate: checks if KYC has expired and blocks withdrawals.
  /// Returns true if KYC is valid (not expired).
  Future<bool> isKycValid(Session session, String userId);

  /// Read the compliance log for a user (or all users for admin).
  Future<List<ComplianceLogEntry>> complianceLog(
    Session session, {
    String? userId,
    int limit = 50,
  });
}
