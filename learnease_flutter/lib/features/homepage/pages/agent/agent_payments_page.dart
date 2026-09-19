import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentPaymentsPage extends StatelessWidget {
  const AgentPaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Payments', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Revenue from student subscriptions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.account_balance_wallet_outlined,
                iconBg: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: currencyFormat.format(856000),
                label: 'Total Revenue',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.calendar_month_outlined,
                iconBg: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
                value: currencyFormat.format(128000),
                label: 'This Month',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.schedule_outlined,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: currencyFormat.format(42000),
                label: 'Pending',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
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
                type: _PaymentType.received,
              ),
              const Divider(height: 24, color: AppColors.line),
              _PaymentRow(
                studentName: 'Bob Martinez',
                amount: currencyFormat.format(18000),
                date: 'Sep 16, 2026',
                type: _PaymentType.received,
              ),
              const Divider(height: 24, color: AppColors.line),
              _PaymentRow(
                studentName: 'Carol Chen',
                amount: currencyFormat.format(32000),
                date: 'Sep 14, 2026',
                type: _PaymentType.received,
              ),
              const Divider(height: 24, color: AppColors.line),
              _PaymentRow(
                studentName: 'David Kim',
                amount: currencyFormat.format(15000),
                date: 'Sep 12, 2026',
                type: _PaymentType.received,
              ),
              const Divider(height: 24, color: AppColors.line),
              _PaymentRow(
                studentName: 'Fatima Yusuf',
                amount: currencyFormat.format(22000),
                date: 'Sep 10, 2026',
                type: _PaymentType.received,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 48,
                color: AppColors.dotInactive,
              ),
              const SizedBox(height: 12),
              Text(
                'No more transactions',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'New payments will appear here.',
                style: AppTextStyles.body14.copyWith(
                  color: AppColors.inkSoft,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _PaymentType { received }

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

class _PaymentRow extends StatelessWidget {
  final String studentName;
  final String amount;
  final String date;
  final _PaymentType type;

  const _PaymentRow({
    required this.studentName,
    required this.amount,
    required this.date,
    required this.type,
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
            borderRadius: BorderRadius.circular(10),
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
