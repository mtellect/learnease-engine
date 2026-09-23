import 'package:learnease_client/learnease_client.dart';

import 'i_kyc_service.dart';

/// KYC pipeline service wrapping the generated [EndpointKyc].
class KycService implements IKycService {
  final EndpointKyc _kyc;

  KycService({required EndpointKyc kyc}) : _kyc = kyc;

  @override
  Future<KycSubmission> submitKyc(
    String userId,
    UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  ) => _kyc.submitKyc(userId, role, documentType, documentUrl, selfieUrl);

  @override
  Future<KycSubmission?> getKycStatus(String userId) => _kyc.getStatus(userId);

  @override
  Future<KycSubmission> verifyKyc(
    String submissionId,
    bool passed, {
    String? vendorRef,
  }) => _kyc.verifyKyc(submissionId, passed, vendorRef: vendorRef);

  @override
  Future<BankDetails> captureBank(
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  ) => _kyc.captureBank(
    userId,
    bankName,
    accountNumber,
    holderName,
    verifiedFullName,
  );

  @override
  Future<BankDetails?> getBankDetails(String userId) =>
      _kyc.getBankDetails(userId);

  @override
  Future<bool> isKycValid(String userId) => _kyc.isKycValid(userId);

  @override
  Future<List<ComplianceLogEntry>> complianceLog({
    String? userId,
    int limit = 50,
  }) => _kyc.complianceLog(userId: userId ?? '', limit: limit);
}
