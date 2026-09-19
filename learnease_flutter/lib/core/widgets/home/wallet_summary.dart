import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../resources/app_colors.dart';
import '../../resources/app_text_styles.dart';

class WalletSummary extends StatelessWidget {
  final Wallet wallet;
  final String? label;
  final VoidCallback? onViewAll;

  const WalletSummary({
    super.key,
    required this.wallet,
    this.label,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return Material(
      color: AppColors.deepGreen,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label ?? 'Wallet Balance',
                  style: AppTextStyles.body14.copyWith(
                    color: AppColors.surface.withValues(alpha: 0.7),
                  ),
                ),
                if (onViewAll != null)
                  TextButton(
                    onPressed: onViewAll,
                    child: Text(
                      'View all',
                      style: AppTextStyles.label13Bold.copyWith(
                        color: AppColors.gold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              currencyFormat.format(wallet.balance),
              style: AppTextStyles.h1Desktop.copyWith(
                color: AppColors.surface,
              ),
            ),
            if (wallet.recentTransactions.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Divider(color: AppColors.line, height: 1),
              const SizedBox(height: 12),
              _TransactionRow(transaction: wallet.recentTransactions.first),
            ],
          ],
        ),
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final WalletTransaction transaction;

  const _TransactionRow({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.type == TransactionType.credit;
    final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);

    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.surface.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: AppColors.surface,
            size: 16,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            transaction.description,
            style: AppTextStyles.body14.copyWith(color: AppColors.surface),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(
          '${isCredit ? '+' : ''}${currencyFormat.format(transaction.amount)}',
          style: AppTextStyles.label14Bold.copyWith(
            color: isCredit ? AppColors.gold : AppColors.surface,
          ),
        ),
      ],
    );
  }
}
