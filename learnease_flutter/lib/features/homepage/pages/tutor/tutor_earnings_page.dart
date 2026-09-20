import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/home/wallet_summary.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../tutor_management/providers/tutor_management_provider.dart';

/// Tutor earnings: wallet + PND breakdown + accruals (POC ch.5.4).
@RoutePage()
class TutorEarningsPage extends StatefulWidget {
  const TutorEarningsPage({super.key});

  @override
  State<TutorEarningsPage> createState() => _TutorEarningsPageState();
}

class _TutorEarningsPageState extends State<TutorEarningsPage> {
  static const _tutorId = 'tutor-jane';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TutorManagementProvider>().loadEarnings(_tutorId);
    });
  }

  Future<void> _withdraw() async {
    final provider = context.read<TutorManagementProvider>();
    final available = provider.earnings?.pndWithdrawable ?? 0;
    final controller = TextEditingController(
      text: available.toStringAsFixed(0),
    );
    final amount = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdraw'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Amount (₦)',
            helperText: 'Available: ₦${available.toStringAsFixed(0)}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(
              context,
            ).pop(double.tryParse(controller.text.trim())),
            child: const Text('Request'),
          ),
        ],
      ),
    );
    if (amount == null || !mounted) return;
    await provider.requestWithdrawal(_tutorId, amount);
    if (!mounted) return;
    final result = provider.withdrawal;
    if (result != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorManagementProvider>();
    final earnings = provider.earnings;

    if (provider.loading && earnings == null) {
      return const LoadingView();
    }
    if (provider.error != null && earnings == null) {
      return ErrorView(
        message: provider.error!,
        onRetry: () =>
            context.read<TutorManagementProvider>().loadEarnings(_tutorId),
      );
    }
    if (earnings == null) {
      return const EmptyState(message: 'No earnings yet.');
    }

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            const PageHeader(
              eyebrow: 'Wallet',
              title: 'Earnings',
              subtitle: 'Track payouts and session income',
            ),
            const SizedBox(height: 20),
            WalletSummary(wallet: earnings.wallet),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 12.0;
                final cardWidth = (constraints.maxWidth - spacing * 2) / 3;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.account_balance_wallet,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '₦${earnings.totalEarned.toStringAsFixed(0)}',
                        label: 'Total Earned',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.lock_outline,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '₦${earnings.pndLocked.toStringAsFixed(0)}',
                        label: 'PND Locked',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.schedule_send,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value:
                            '₦${earnings.pndWithdrawable.toStringAsFixed(0)}',
                        label: 'Withdrawable',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 18,
                    color: AppColors.deepGreen,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Earnings post after each session but stay PND-locked '
                      'until the cycle completes. ₦'
                      '${earnings.pndReleasable.toStringAsFixed(0)} is '
                      'releasable.',
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            LearneaseButton(
              label: 'Withdraw',
              isEnabled: earnings.pndWithdrawable > 0,
              onPressed: earnings.pndWithdrawable > 0 ? _withdraw : null,
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.line),
                boxShadow: AppShadows.shadowSm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Accruals', style: AppTextStyles.tileTitle),
                  const SizedBox(height: 12),
                  if (earnings.entries.isEmpty)
                    const EmptyState(
                      icon: Icons.receipt_long_outlined,
                      title: 'No accruals yet',
                      message: 'Completed sessions will appear here.',
                    )
                  else
                    ...earnings.entries.map(
                      (e) => _EarningRow(earning: e),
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

class _EarningRow extends StatelessWidget {
  final TutorEarning earning;

  const _EarningRow({required this.earning});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (earning.state) {
      PndState.posted => ('Locked', AppColors.goldInk),
      PndState.releasable => ('Releasable', AppColors.infoBlueDeep),
      PndState.withdrawable => ('Withdrawable', AppColors.deepGreen),
      PndState.contested => ('Contested', AppColors.error),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(earning.subject, style: AppTextStyles.tileTitle),
                const SizedBox(height: 2),
                Text(
                  '${earning.studentName} · '
                  '${DateFormat('d MMM').format(earning.date)}',
                  style: AppTextStyles.tileMeta,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₦${earning.amount.toStringAsFixed(0)}',
                style: AppTextStyles.tileTitle,
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: AppTextStyles.label11Bold.copyWith(color: color),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
