import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/wallet_summary.dart';

@RoutePage()
class TutorEarningsPage extends StatelessWidget {
  const TutorEarningsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Earnings', style: context.headingLarge),
        const SizedBox(height: 20),
        WalletSummary(wallet: MockData.tutorWallet),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.account_balance_wallet,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '₦186,000',
                label: 'Total Earned',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.calendar_month,
                iconBg: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
                value: '₦18,000',
                label: 'This Month',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.schedule_send,
                iconBg: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: '₦6,000',
                label: 'Pending Payout',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Payout History', style: AppTextStyles.tileTitle),
              const SizedBox(height: 32),
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.receipt_long,
                      size: 48,
                      color: AppColors.dotInactive,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No payouts yet',
                      style: AppTextStyles.label14Bold.copyWith(
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete sessions and request a payout to see your history here.',
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.inkSoft,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.h1Desktop.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.tileMeta),
        ],
      ),
    );
  }
}
