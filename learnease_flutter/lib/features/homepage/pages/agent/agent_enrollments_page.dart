import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentEnrollmentsPage extends StatelessWidget {
  const AgentEnrollmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Enrollments', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Active students and their progress',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.check_circle_outline,
                iconBg: AppColors.surfaceTint,
                iconColor: AppColors.deepGreen,
                value: '8',
                label: 'Active',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.hourglass_top_outlined,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '3',
                label: 'Pending',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.event_busy_outlined,
                iconBg: AppColors.errorBg,
                iconColor: AppColors.error,
                value: '2',
                label: 'Expired',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _EnrollmentCard(
          studentName: 'Alice Johnson',
          subject: 'Mathematics',
          status: _EnrollmentStatus.active,
          date: 'Sep 10, 2026',
        ),
        const SizedBox(height: 12),
        _EnrollmentCard(
          studentName: 'Bob Martinez',
          subject: 'Physics',
          status: _EnrollmentStatus.pending,
          date: 'Sep 15, 2026',
        ),
        const SizedBox(height: 12),
        _EnrollmentCard(
          studentName: 'Carol Chen',
          subject: 'English Literature',
          status: _EnrollmentStatus.active,
          date: 'Sep 5, 2026',
        ),
        const SizedBox(height: 12),
        _EnrollmentCard(
          studentName: 'David Kim',
          subject: 'Chemistry',
          status: _EnrollmentStatus.expired,
          date: 'Aug 20, 2026',
        ),
        const SizedBox(height: 12),
        _EnrollmentCard(
          studentName: 'Fatima Yusuf',
          subject: 'Biology',
          status: _EnrollmentStatus.active,
          date: 'Sep 12, 2026',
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
                Icons.how_to_reg_outlined,
                size: 48,
                color: AppColors.dotInactive,
              ),
              const SizedBox(height: 12),
              Text(
                'No more enrollments',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Enrolled students will appear here.',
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

enum _EnrollmentStatus { active, pending, expired }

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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(10),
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
                    borderRadius: BorderRadius.circular(6),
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
