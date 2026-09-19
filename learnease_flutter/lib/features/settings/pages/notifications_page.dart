import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

@RoutePage()
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Notifications', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Manage how you receive notifications',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),

        // Push notifications
        _SectionHeader(title: 'Push Notifications'),
        const SizedBox(height: 12),
        _NotificationTile(
          title: 'Session Reminders',
          subtitle: 'Get notified before upcoming sessions',
          value: true,
          onChanged: (v) {},
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'New Messages',
          subtitle: 'Chat messages from tutors and students',
          value: true,
          onChanged: (v) {},
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Homework Updates',
          subtitle: 'When homework is graded or assigned',
          value: false,
          onChanged: (v) {},
        ),
        const SizedBox(height: 24),

        // Email notifications
        _SectionHeader(title: 'Email Notifications'),
        const SizedBox(height: 12),
        _NotificationTile(
          title: 'Weekly Summary',
          subtitle: 'Receive a weekly activity digest',
          value: false,
          onChanged: (v) {},
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Payment Alerts',
          subtitle: 'Payout and transaction notifications',
          value: true,
          onChanged: (v) {},
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Marketing',
          subtitle: 'New features and promotions',
          value: false,
          onChanged: (v) {},
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTextStyles.label13Bold.copyWith(
        color: AppColors.muted,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _NotificationTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.label14Bold),
                const SizedBox(height: 2),
                Text(subtitle, style: AppTextStyles.tileMeta),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.deepGreen,
          ),
        ],
      ),
    );
  }
}
