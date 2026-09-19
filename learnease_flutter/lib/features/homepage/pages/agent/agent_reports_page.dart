import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentReportsPage extends StatelessWidget {
  const AgentReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      symbol: '\u20A6',
      decimalDigits: 0,
    );

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Reports', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Agency performance and analytics',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.people_outlined,
                iconBg: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: '24',
                label: 'Total Students',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.account_balance_wallet_outlined,
                iconBg: AppColors.infoBlueSoft,
                iconColor: AppColors.infoBlueDeep,
                value: currencyFormat.format(856000),
                label: 'Revenue',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.school_outlined,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '142',
                label: 'Sessions',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _ReportCard(
          title: 'Enrollment Trends',
          subtitle: 'Student enrollment over the past 6 months',
          icon: Icons.trending_up_outlined,
          iconColor: AppColors.deepGreen,
        ),
        const SizedBox(height: 12),
        _ReportCard(
          title: 'Revenue Breakdown',
          subtitle: 'Subject-wise revenue distribution',
          icon: Icons.pie_chart_outline,
          iconColor: AppColors.infoBlueDeep,
        ),
        const SizedBox(height: 12),
        _ReportCard(
          title: 'Tutor Performance',
          subtitle: 'Ratings and session completion rates',
          icon: Icons.star_outline,
          iconColor: AppColors.goldInk,
        ),
        const SizedBox(height: 12),
        _ReportCard(
          title: 'Student Retention',
          subtitle: 'Renewal and churn analysis',
          icon: Icons.autorenew_outlined,
          iconColor: AppColors.deepGreen,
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
                Icons.analytics_outlined,
                size: 48,
                color: AppColors.dotInactive,
              ),
              const SizedBox(height: 12),
              Text(
                'More reports coming soon',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Detailed analytics will be available as your data grows.',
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

class _ReportCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const _ReportCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.tileMeta),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: AppColors.muted,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
