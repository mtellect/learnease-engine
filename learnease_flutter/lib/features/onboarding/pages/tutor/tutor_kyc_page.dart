import 'dart:typed_data';

import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../../kyc/providers/kyc_provider.dart';
import '../../providers/tutor/tutor_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';

@RoutePage()
class TutorKycPage extends StatefulWidget {
  const TutorKycPage({super.key});

  @override
  State<TutorKycPage> createState() => _TutorKycPageState();
}

class _TutorKycPageState extends State<TutorKycPage> {
  bool _kycSubmitted = false;
  bool _bankCaptured = false;

  Uint8List? _documentBytes;
  String? _documentName;
  Uint8List? _selfieBytes;
  String? _selfieName;

  final _bankController = TextEditingController();
  final _accountController = TextEditingController();
  final _holderController = TextEditingController();

  @override
  void dispose() {
    _bankController.dispose();
    _accountController.dispose();
    _holderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorWizardProvider>();
    final kycProvider = context.watch<KycProvider>();
    final loading = provider.loading || kycProvider.loading;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width > 600 ? 80 : 24,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 4 OF 4'),
          const SizedBox(height: 8),
          Text(
            'Identity Verification',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Upload a government ID and take a selfie for verification.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  WizardCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FilePickRow(
                          icon: Icons.badge_outlined,
                          label: 'Government ID',
                          picked: _documentName != null,
                          onTap: () => _pickFile('document'),
                        ),
                        const SizedBox(height: 16),
                        _FilePickRow(
                          icon: Icons.camera_alt_outlined,
                          label: 'Selfie',
                          picked: _selfieName != null,
                          onTap: () => _pickFile('selfie'),
                        ),
                        if (_kycSubmitted) ...[
                          const SizedBox(height: 16),
                          _buildStatusChip(kycProvider.submission?.status),
                        ],
                      ],
                    ),
                  ),
                  if (_kycSubmitted) ...[
                    const SizedBox(height: 16),
                    WizardCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bank Account',
                            style: AppTextStyles.label14Bold.copyWith(
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Required for tutor payouts. Name must match your ID.',
                            style: AppTextStyles.body14.copyWith(
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildBankField(
                            controller: _bankController,
                            label: 'Bank Name',
                            hint: 'e.g. Chase, Wells Fargo',
                          ),
                          const SizedBox(height: 12),
                          _buildBankField(
                            controller: _accountController,
                            label: 'Account Number',
                            hint: 'Last 4-9 digits',
                          ),
                          const SizedBox(height: 12),
                          _buildBankField(
                            controller: _holderController,
                            label: 'Account Holder Name',
                            hint: 'Must match your government ID',
                          ),
                          if (_bankCaptured &&
                              kycProvider.bankDetails != null) ...[
                            const SizedBox(height: 12),
                            _buildNameMatchResult(
                              kycProvider.bankDetails!.holderNameMatchesId,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: LearneaseButton(
              label: _submitLabel,
              isLoading: loading,
              onPressed: _canSubmit
                  ? () => _onSubmit(kycProvider, provider)
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  String get _submitLabel {
    if (!_kycSubmitted) return 'Submit KYC';
    if (!_bankCaptured) return 'Save Bank Details';
    return 'Submit Application';
  }

  bool get _canSubmit {
    if (!_kycSubmitted) {
      return _documentBytes != null && _selfieBytes != null;
    }
    if (!_bankCaptured) {
      return _bankController.text.isNotEmpty &&
          _accountController.text.isNotEmpty &&
          _holderController.text.isNotEmpty;
    }
    return true;
  }

  Future<void> _pickFile(String prefix) async {
    final result = await FilePicker.pickFiles(
      type: prefix == 'selfie' ? FileType.image : FileType.any,
    );
    if (result.isEmpty) return;

    final file = result.single;
    final bytes = await file.readAsBytes();

    if (!mounted) return;
    setState(() {
      if (prefix == 'document') {
        _documentBytes = bytes;
        _documentName = file.name;
      } else {
        _selfieBytes = bytes;
        _selfieName = file.name;
      }
    });
  }

  void _submitKyc(KycProvider kycProvider) {
    kycProvider.submitKyc(
      documentType: 'passport',
      documentBytes: _documentBytes!,
      documentName: _documentName!,
      selfieBytes: _selfieBytes!,
      selfieName: _selfieName!,
      onSuccess: () {
        setState(() => _kycSubmitted = true);
        // Simulate vendor verification after a short delay.
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted && kycProvider.submission != null) {
            kycProvider.verifyKyc(
              submissionId: kycProvider.submission!.id,
              passed: true,
              vendorRef: 'poc-vendor-001',
            );
          }
        });
      },
      onError: (error) => ToastUtils.showError(context, message: error),
    );
  }

  void _captureBank(KycProvider kycProvider) {
    kycProvider.captureBank(
      bankName: _bankController.text.trim(),
      accountNumber: _accountController.text.trim(),
      holderName: _holderController.text.trim(),
      verifiedFullName: 'Tutor Name',
      onSuccess: () => setState(() => _bankCaptured = true),
      onError: (error) => ToastUtils.showError(context, message: error),
    );
  }

  void _onSubmit(KycProvider kycProvider, TutorWizardProvider provider) {
    if (!_kycSubmitted) {
      _submitKyc(kycProvider);
    } else if (!_bankCaptured) {
      _captureBank(kycProvider);
    } else {
      provider.submit(
        onSuccess: () => context.router.push(const TutorWizardSubmittedRoute()),
        onError: (error) => ToastUtils.showError(context, message: error),
      );
    }
  }

  Widget _buildStatusChip(KycStatus? status) {
    final label = switch (status) {
      KycStatus.pending => 'Under Review',
      KycStatus.verified => 'Verified',
      KycStatus.failed => 'Failed',
      _ => 'Not Submitted',
    };
    final color = switch (status) {
      KycStatus.pending => AppColors.gold,
      KycStatus.verified => AppColors.deepGreen,
      KycStatus.failed => AppColors.error,
      _ => AppColors.muted,
    };

    return Row(
      children: [
        Icon(
          status == KycStatus.verified
              ? Icons.verified
              : status == KycStatus.failed
              ? Icons.error_outline
              : Icons.hourglass_top,
          color: color,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: AppTextStyles.label14Bold.copyWith(color: color),
        ),
      ],
    );
  }

  Widget _buildBankField({
    required TextEditingController controller,
    required String label,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: AppTextStyles.body14.copyWith(color: AppColors.muted),
        labelStyle: AppTextStyles.body14.copyWith(color: AppColors.muted),
        filled: true,
        fillColor: AppColors.surfaceSoft,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.deepGreen, width: 2),
        ),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildNameMatchResult(bool matches) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: matches ? AppColors.mint : AppColors.errorBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            matches ? Icons.check_circle_outline : Icons.warning_amber,
            color: matches ? AppColors.deepGreen : AppColors.error,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              matches
                  ? 'Name matches your verified ID.'
                  : 'Name does not match your ID. Please re-enter.',
              style: AppTextStyles.body14.copyWith(
                color: matches ? AppColors.deepGreen : AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple file-pick indicator row. Reads bytes locally — no service calls.
class _FilePickRow extends StatelessWidget {
  const _FilePickRow({
    required this.icon,
    required this.label,
    required this.picked,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool picked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: picked ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: picked ? AppColors.mint : AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: picked ? AppColors.deepGreen : AppColors.line,
            width: picked ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              picked ? Icons.check_circle_outline : icon,
              color: picked ? AppColors.deepGreen : AppColors.muted,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.label14Bold.copyWith(
                      color: picked ? AppColors.deepGreen : AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    picked ? 'Selected' : 'Tap to pick file',
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
