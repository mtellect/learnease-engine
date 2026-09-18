import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../providers/demo/demo_wizard_provider.dart';
import '../../widgets/wizard_avatar.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';

/// Step 4: review the demo summary, then confirm the booking.
@RoutePage()
class ConfirmDemoPage extends StatelessWidget {
  const ConfirmDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    final draft = provider.draft;
    final pad = context.pagePadding;
    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, 32),
      children: [
        const WizardEyebrow(text: 'Step 4 · Confirm'),
        const SizedBox(height: 8),
        Text('One last check', style: context.headingLarge),
        const SizedBox(height: 6),
        Text(
          'Free — nothing is charged for demos.',
          style: TextStyle(
            fontSize: context.bodySize,
            color: AppColors.muted,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.isDesktop ? 560 : double.infinity,
            ),
            child: WizardCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _SummaryRow(
                    icon: Icons.person_rounded,
                    label: 'Child',
                    value: draft.wardName ?? '—',
                  ),
                  const _Divider(),
                  _SummaryRow(
                    icon: Icons.menu_book_rounded,
                    label: 'Subject',
                    value: draft.subjectName ?? draft.subjectCode ?? '—',
                  ),
                  const _Divider(),
                  _SummaryRow(
                    icon: Icons.school_rounded,
                    label: 'Tutor',
                    value: draft.tutorName ?? '—',
                    avatar: draft.tutorName != null
                        ? WizardAvatar(letter: draft.tutorName![0], size: 32)
                        : null,
                  ),
                  const _Divider(),
                  _SummaryRow(
                    icon: Icons.access_time_rounded,
                    label: 'When',
                    value: draft.slotLabel ?? '—',
                  ),
                  const _Divider(),
                  _SummaryRow(
                    icon: Icons.videocam_rounded,
                    label: 'Length',
                    value: '30 minutes, recorded',
                  ),
                ],
              ),
            ),
          ),
        ),
        if (provider.error != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.errorBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.errorBorder),
            ),
            child: Text(provider.error!, style: AppTextStyles.errorText),
          ),
        ],
        const SizedBox(height: 24),
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.isDesktop ? 400 : double.infinity,
            ),
            child: provider.loading
                ? const Center(child: CircularProgressIndicator())
                : _ConfirmButton(
                    onTap: () => provider.confirmBooking(
                      onSuccess: (booking) {
                        if (!context.mounted) return;
                        context.router.root.replaceAll([
                          BookedRoute(booking: booking),
                        ]);
                      },
                      onError: (error) {
                        // Error is set in provider state, UI will rebuild
                      },
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Widget? avatar;

  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
    this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.deepGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 17, color: AppColors.deepGreen),
          ),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.summaryLabel),
          const Spacer(),
          if (avatar != null) ...[avatar!, const SizedBox(width: 8)],
          Text(value, style: AppTextStyles.summaryValue),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.line);
  }
}

class _ConfirmButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ConfirmButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.brandDeep, AppColors.brandDark],
          ),
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: AppColors.deepGreen.withValues(alpha: 0.55),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: Text('Confirm free demo', style: AppTextStyles.buttonText),
        ),
      ),
    );
  }
}
