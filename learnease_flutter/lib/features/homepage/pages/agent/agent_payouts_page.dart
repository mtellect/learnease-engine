import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class AgentPayoutsPage extends StatelessWidget {
  const AgentPayoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            const PageHeader(
              eyebrow: 'Wallet',
              title: 'Payouts',
              subtitle: 'Your earnings and withdrawal history',
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF18603F), AppColors.brandDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: AppShadows.shadowLg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.account_balance_wallet_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Available Balance',
                        style: AppTextStyles.body14.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    currencyFormat.format(324000),
                    style: AppTextStyles.h1Desktop.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.deepGreen,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        'Request Payout',
                        style: AppTextStyles.buttonText.copyWith(
                          color: AppColors.deepGreen,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 12.0;
                final cardWidth = (constraints.maxWidth - spacing) / 2;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.trending_up_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: currencyFormat.format(856000),
                        label: 'Total Earned',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.schedule_send_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: currencyFormat.format(42000),
                        label: 'Pending',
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
                  const SizedBox(height: 16),
                  _PayoutRow(
                    amount: currencyFormat.format(150000),
                    date: 'Sep 15, 2026',
                    method: 'Bank Transfer',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PayoutRow(
                    amount: currencyFormat.format(85000),
                    date: 'Aug 28, 2026',
                    method: 'Bank Transfer',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PayoutRow(
                    amount: currencyFormat.format(120000),
                    date: 'Aug 10, 2026',
                    method: 'Bank Transfer',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No more payouts',
              message: 'Completed payouts will appear here.',
            ),
          ],
        ),
      ),
    );
  }
}

class _PayoutRow extends StatelessWidget {
  final String amount;
  final String date;
  final String method;

  const _PayoutRow({
    required this.amount,
    required this.date,
    required this.method,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surfaceTint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.arrow_upward_rounded,
            color: AppColors.deepGreen,
            size: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(method, style: AppTextStyles.tileTitle),
              const SizedBox(height: 2),
              Text(date, style: AppTextStyles.tileMeta),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              amount,
              style: AppTextStyles.label14Bold.copyWith(
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Completed',
                style: AppTextStyles.label11Bold.copyWith(
                  color: AppColors.deepGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
