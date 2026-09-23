import 'package:auto_route/auto_route.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class AgentPaymentsPage extends StatelessWidget {
  const AgentPaymentsPage({super.key});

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
              eyebrow: 'Revenue',
              title: 'Payments',
              subtitle: 'Revenue from student subscriptions',
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () =>
                    AutoTabsRouter.of(context).navigate(LedgerRoute()),
                // onPressed: () => context.router.push(const LedgerRoute()),
                icon: const Icon(Icons.account_balance, size: 18),
                label: const Text('Open ledger'),
              ),
            ),
            const SizedBox(height: 20),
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
                        icon: Icons.account_balance_wallet_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: currencyFormat.format(856000),
                        label: 'Total Revenue',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.calendar_month_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: currencyFormat.format(128000),
                        label: 'This Month',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.schedule_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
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
                  Text('Recent Transactions', style: AppTextStyles.tileTitle),
                  const SizedBox(height: 16),
                  _PaymentRow(
                    studentName: 'Alice Johnson',
                    amount: currencyFormat.format(25000),
                    date: 'Sep 18, 2026',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PaymentRow(
                    studentName: 'Bob Martinez',
                    amount: currencyFormat.format(18000),
                    date: 'Sep 16, 2026',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PaymentRow(
                    studentName: 'Carol Chen',
                    amount: currencyFormat.format(32000),
                    date: 'Sep 14, 2026',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PaymentRow(
                    studentName: 'David Kim',
                    amount: currencyFormat.format(15000),
                    date: 'Sep 12, 2026',
                  ),
                  const Divider(height: 24, color: AppColors.line),
                  _PaymentRow(
                    studentName: 'Fatima Yusuf',
                    amount: currencyFormat.format(22000),
                    date: 'Sep 10, 2026',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No more transactions',
              message: 'New payments will appear here.',
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final String studentName;
  final String amount;
  final String date;

  const _PaymentRow({
    required this.studentName,
    required this.amount,
    required this.date,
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
            Icons.arrow_downward_rounded,
            color: AppColors.deepGreen,
            size: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(studentName, style: AppTextStyles.tileTitle),
              const SizedBox(height: 2),
              Text(date, style: AppTextStyles.tileMeta),
            ],
          ),
        ),
        Text(
          '+$amount',
          style: AppTextStyles.label14Bold.copyWith(
            color: AppColors.deepGreen,
          ),
        ),
      ],
    );
  }
}
