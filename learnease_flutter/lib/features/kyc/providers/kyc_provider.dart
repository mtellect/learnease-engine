import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';
import 'package:learnease_flutter/features/kyc/services/i_kyc_service.dart';
import 'package:learnease_flutter/core/services/i_storage_service.dart';

/// KYC pipeline state (POC ch.14.1).
///
/// Owns the full upload-then-submit flow: uploads files via
/// [IStorageService] (presigned URLs), then submits the resulting
/// URLs to [IKycService]. The UI never touches storage directly.
class KycProvider extends ChangeNotifier {
  final IKycService _kycService;
  final IStorageService _storageService;
  final AuthenticationProvider _auth;

  KycProvider({
    required this._kycService,
    required this._storageService,
    required this._auth,
  }) {
    _auth.addListener(_onAuthChanged);
  }

  KycSubmission? _submission;
  BankDetails? _bankDetails;
  List<ComplianceLogEntry> _log = [];
  bool _loading = false;
  String? _error;

  KycSubmission? get submission => _submission;
  BankDetails? get bankDetails => _bankDetails;
  List<ComplianceLogEntry> get log => _log;
  bool get loading => _loading;
  String? get error => _error;

  String get _userId => _auth.profile?.userId ?? _auth.result?.userId ?? '';
  UserRole get _role => _auth.role ?? UserRole.student;

  void _onAuthChanged() {
    if (_userId.isNotEmpty) load();
  }

  Future<void> load() async {
    if (_userId.isEmpty) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _submission = await _kycService.getKycStatus(_userId);
      _bankDetails = await _kycService.getBankDetails(_userId);
      _log = await _kycService.complianceLog(userId: _userId);
    } catch (e) {
      _error = '$e';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Upload files to storage, then submit KYC with the resulting URLs.
  Future<void> submitKyc({
    required String documentType,
    required Uint8List documentBytes,
    required String documentName,
    required Uint8List selfieBytes,
    required String selfieName,
    required VoidCallback onSuccess,
    required void Function(String error) onError,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final urls = await _storageService.uploadFiles(
        {
          'doc_$documentName': ByteData.sublistView(documentBytes),
          'selfie_$selfieName': ByteData.sublistView(selfieBytes),
        },
        folder: 'kyc',
      );

      final documentUrl = urls['doc_$documentName'];
      final selfieUrl = urls['selfie_$selfieName'];
      if (documentUrl == null || selfieUrl == null) {
        throw Exception('File upload failed.');
      }

      _submission = await _kycService.submitKyc(
        _userId,
        _role,
        documentType,
        documentUrl,
        selfieUrl,
      );

      _loading = false;
      notifyListeners();
      onSuccess();
    } catch (e) {
      final msg = '$e';
      _error = msg;
      _loading = false;
      notifyListeners();
      onError(msg);
    }
  }

  Future<void> verifyKyc({
    required String submissionId,
    required bool passed,
    String? vendorRef,
    VoidCallback? onSuccess,
    void Function(String error)? onError,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _submission = await _kycService.verifyKyc(
        submissionId,
        passed,
        vendorRef: vendorRef,
      );
      _loading = false;
      notifyListeners();
      onSuccess?.call();
    } catch (e) {
      final msg = '$e';
      _error = msg;
      _loading = false;
      notifyListeners();
      onError?.call(msg);
    }
  }

  Future<void> captureBank({
    required String bankName,
    required String accountNumber,
    required String holderName,
    required String verifiedFullName,
    required VoidCallback onSuccess,
    required void Function(String error) onError,
  }) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _bankDetails = await _kycService.captureBank(
        _userId,
        bankName,
        accountNumber,
        holderName,
        verifiedFullName,
      );
      _loading = false;
      notifyListeners();
      onSuccess();
    } catch (e) {
      final msg = '$e';
      _error = msg;
      _loading = false;
      notifyListeners();
      onError(msg);
    }
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    super.dispose();
  }
}
