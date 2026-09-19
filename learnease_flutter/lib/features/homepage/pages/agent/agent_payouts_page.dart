import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentPayoutsPage extends StatelessWidget {
  const AgentPayoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Payouts', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Your earnings and withdrawal history',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.deepGreen,
            borderRadius: BorderRadius.circular(14),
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
                      borderRadius: BorderRadius.circular(10),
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
                      color: Colors.white.withValues(alpha: 0.8),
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
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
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
        Row(
          children: [
            Expanded(
              child: _MiniStatCard(
                icon: Icons.trending_up_outlined,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: currencyFormat.format(856000),
                label: 'Total Earned',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _MiniStatCard(
                icon: Icons.schedule_send_outlined,
                iconBg: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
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
              Text('Payout History', style: AppTextStyles.tileTitle),
              const SizedBox(height: 16),
              _PayoutRow(
                amount: currencyFormat.format(150000),
                date: 'Sep 15, 2026',
                status: _PayoutStatus.completed,
                method: 'Bank Transfer',
              ),
              const Divider(height: 24, color: AppColors.line),
              _PayoutRow(
                amount: currencyFormat.format(85000),
                date: 'Aug 28, 2026',
                status: _PayoutStatus.completed,
                method: 'Bank Transfer',
              ),
              const Divider(height: 24, color: AppColors.line),
              _PayoutRow(
                amount: currencyFormat.format(120000),
                date: 'Aug 10, 2026',
                status: _PayoutStatus.completed,
                method: 'Bank Transfer',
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
                'No more payouts',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Completed payouts will appear here.',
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

enum _PayoutStatus { completed }

class _MiniStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;

  const _MiniStatCard({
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

class _PayoutRow extends StatelessWidget {
  final String amount;
  final String date;
  final _PayoutStatus status;
  final String method;

  const _PayoutRow({
    required this.amount,
    required this.date,
    required this.status,
    required this.method,
  });

  String get _statusLabel =>
      status == _PayoutStatus.completed ? 'Completed' : 'Processing';

  Color get _statusBg => status == _PayoutStatus.completed
      ? AppColors.surfaceTint
      : AppColors.goldSoft;

  Color get _statusColor => status == _PayoutStatus.completed
      ? AppColors.deepGreen
      : AppColors.goldInk;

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
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: _statusBg,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                _statusLabel,
                style: AppTextStyles.label11Bold.copyWith(
                  color: _statusColor,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
