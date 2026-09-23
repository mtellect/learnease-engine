import 'package:learnease_client/learnease_client.dart';

/// KYC pipeline data contract (POC ch.14.1).
///
/// Document and selfie fields store the uploaded file URLs (from MinIO/S3),
/// not content hashes. The Flutter page uploads via [IStorageService] first,
/// then passes the resulting URLs here.
abstract class IKycService {
  Future<KycSubmission> submitKyc(
    String userId,
    UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  );

  Future<KycSubmission?> getKycStatus(String userId);

  Future<KycSubmission> verifyKyc(
    String submissionId,
    bool passed, {
    String? vendorRef,
  });

  Future<BankDetails> captureBank(
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  );

  Future<BankDetails?> getBankDetails(String userId);

  Future<bool> isKycValid(String userId);

  Future<List<ComplianceLogEntry>> complianceLog({
    String? userId,
    int limit = 50,
  });
}
