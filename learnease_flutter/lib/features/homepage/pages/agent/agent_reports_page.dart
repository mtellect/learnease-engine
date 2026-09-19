import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class AgentReportsPage extends StatelessWidget {
  const AgentReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      symbol: '₦',
      decimalDigits: 0,
    );

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            const PageHeader(
              eyebrow: 'Analytics',
              title: 'Reports',
              subtitle: 'Agency performance and analytics',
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
                      child: const StatCard(
                        icon: Icons.people_outlined,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '24',
                        label: 'Total Students',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.account_balance_wallet_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: currencyFormat.format(856000),
                        label: 'Revenue',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.school_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '142',
                        label: 'Sessions',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            HoverLift(
              child: const _ReportCard(
                title: 'Enrollment Trends',
                subtitle: 'Student enrollment over the past 6 months',
                icon: Icons.trending_up_outlined,
                iconColor: AppColors.deepGreen,
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _ReportCard(
                title: 'Revenue Breakdown',
                subtitle: 'Subject-wise revenue distribution',
                icon: Icons.pie_chart_outline,
                iconColor: AppColors.infoBlueDeep,
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _ReportCard(
                title: 'Tutor Performance',
                subtitle: 'Ratings and session completion rates',
                icon: Icons.star_outline,
                iconColor: AppColors.goldInk,
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _ReportCard(
                title: 'Student Retention',
                subtitle: 'Renewal and churn analysis',
                icon: Icons.autorenew_outlined,
                iconColor: AppColors.deepGreen,
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.analytics_outlined,
              title: 'More reports coming soon',
              message:
                  'Detailed analytics will be available as your data grows.',
            ),
          ],
        ),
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
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
          boxShadow: AppShadows.shadowSm,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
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
            const Icon(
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
