import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/tutor/tutor_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';

@RoutePage()
class TutorKycPage extends StatelessWidget {
  const TutorKycPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorWizardProvider>();
    final app = provider.application;
    final loading = provider.loading;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pagePadding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 4 OF 4'),
          const SizedBox(height: 8),
          Text('Identity Verification', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Upload a government ID and take a selfie for verification.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          WizardCard(
            child: Column(
              children: [
                _buildPlaceholder(
                  icon: Icons.badge_outlined,
                  label: 'Government ID',
                  done: app.kycSubmitted,
                ),
                const SizedBox(height: 16),
                _buildPlaceholder(
                  icon: Icons.camera_alt_outlined,
                  label: 'Selfie',
                  done: app.kycSubmitted,
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: context.pagePadding),
            child: SizedBox(
              width: double.infinity,
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.deepGreen,
                      ),
                    )
                  : app.kycSubmitted
                  ? LearneaseButton(
                      label: 'Submit Application',
                      onPressed: () => provider.submit(
                        onSuccess: () => context.router.push(
                          const TutorWizardSubmittedRoute(),
                        ),
                        onError: (error) {
                          // Error is set in provider state, UI will rebuild
                        },
                      ),
                    )
                  : LearneaseButton(
                      label: 'Submit KYC',
                      onPressed: () => provider.submitKyc(),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildPlaceholder({
    required IconData icon,
    required String label,
    required bool done,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: done ? AppColors.mint : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: done ? AppColors.deepGreen : AppColors.line,
          width: done ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_outline : icon,
            color: done ? AppColors.deepGreen : AppColors.muted,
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
                    color: done ? AppColors.deepGreen : AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  done
                      ? 'Verified (POC placeholder)'
                      : 'Tap to upload (POC placeholder)',
                  style: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
