import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/home/wallet_summary.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class TutorEarningsPage extends StatelessWidget {
  const TutorEarningsPage({super.key});

  @override
  Widget build(BuildContext context) {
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
            WalletSummary(wallet: MockData.tutorWallet),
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
                      child: const StatCard(
                        icon: Icons.account_balance_wallet,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '₦186,000',
                        label: 'Total Earned',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.calendar_month,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '₦18,000',
                        label: 'This Month',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.schedule_send,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '₦6,000',
                        label: 'Pending Payout',
                      ),
                    ),
                  ],
                );
              },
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
                  Text('Payout History', style: AppTextStyles.tileTitle),
                  const EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: 'No payouts yet',
                    message:
                        'Complete sessions and request a payout to see your history here.',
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
