import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class AgentEnrollmentsPage extends StatelessWidget {
  const AgentEnrollmentsPage({super.key});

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
              eyebrow: '5 enrolled',
              title: 'Enrollments',
              subtitle: 'Active students and their progress',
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
                        icon: Icons.check_circle_outline,
                        iconBackground: AppColors.surfaceTint,
                        iconColor: AppColors.deepGreen,
                        value: '8',
                        label: 'Active',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.hourglass_top_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '3',
                        label: 'Pending',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: const StatCard(
                        icon: Icons.event_busy_outlined,
                        iconBackground: AppColors.errorBg,
                        iconColor: AppColors.error,
                        value: '2',
                        label: 'Expired',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            HoverLift(
              child: const _EnrollmentCard(
                studentName: 'Alice Johnson',
                subject: 'Mathematics',
                status: _EnrollmentStatus.active,
                date: 'Sep 10, 2026',
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _EnrollmentCard(
                studentName: 'Bob Martinez',
                subject: 'Physics',
                status: _EnrollmentStatus.pending,
                date: 'Sep 15, 2026',
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _EnrollmentCard(
                studentName: 'Carol Chen',
                subject: 'English Literature',
                status: _EnrollmentStatus.active,
                date: 'Sep 5, 2026',
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _EnrollmentCard(
                studentName: 'David Kim',
                subject: 'Chemistry',
                status: _EnrollmentStatus.expired,
                date: 'Aug 20, 2026',
              ),
            ),
            const SizedBox(height: 12),
            HoverLift(
              child: const _EnrollmentCard(
                studentName: 'Fatima Yusuf',
                subject: 'Biology',
                status: _EnrollmentStatus.active,
                date: 'Sep 12, 2026',
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.how_to_reg_outlined,
              title: 'No more enrollments',
              message: 'Enrolled students will appear here.',
            ),
          ],
        ),
      ),
    );
  }
}

enum _EnrollmentStatus { active, pending, expired }

class _EnrollmentCard extends StatelessWidget {
  final String studentName;
  final String subject;
  final _EnrollmentStatus status;
  final String date;

  const _EnrollmentCard({
    required this.studentName,
    required this.subject,
    required this.status,
    required this.date,
  });

  String get _statusLabel {
    switch (status) {
      case _EnrollmentStatus.active:
        return 'Active';
      case _EnrollmentStatus.pending:
        return 'Pending';
      case _EnrollmentStatus.expired:
        return 'Expired';
    }
  }

  Color get _statusBg {
    switch (status) {
      case _EnrollmentStatus.active:
        return AppColors.surfaceTint;
      case _EnrollmentStatus.pending:
        return AppColors.goldSoft;
      case _EnrollmentStatus.expired:
        return AppColors.errorBg;
    }
  }

  Color get _statusColor {
    switch (status) {
      case _EnrollmentStatus.active:
        return AppColors.deepGreen;
      case _EnrollmentStatus.pending:
        return AppColors.goldInk;
      case _EnrollmentStatus.expired:
        return AppColors.error;
    }
  }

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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.menu_book_outlined,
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
                  Text(subject, style: AppTextStyles.tileMeta),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    _statusLabel,
                    style: AppTextStyles.label11Bold.copyWith(
                      color: _statusColor,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(date, style: AppTextStyles.tileMeta),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
