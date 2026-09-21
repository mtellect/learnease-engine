import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../notification/providers/notification_provider.dart';

@RoutePage()
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final prefs = provider.preferences;

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        // Push notifications
        _SectionHeader(title: 'Push Notifications'),
        const SizedBox(height: 12),
        _NotificationTile(
          title: 'Session Reminders',
          subtitle: 'Get notified before upcoming sessions',
          value: prefs?.pushReminders ?? true,
          onChanged: (v) => _save((p) => p.copyWith(pushReminders: v)),
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'New Messages',
          subtitle: 'Chat messages from tutors and students',
          value: prefs?.pushMessages ?? true,
          onChanged: (v) => _save((p) => p.copyWith(pushMessages: v)),
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Homework Updates',
          subtitle: 'When homework is graded or assigned',
          value: prefs?.pushHomework ?? false,
          onChanged: (v) => _save((p) => p.copyWith(pushHomework: v)),
        ),
        const SizedBox(height: 24),

        // Email notifications
        _SectionHeader(title: 'Email Notifications'),
        const SizedBox(height: 12),
        _NotificationTile(
          title: 'Weekly Summary',
          subtitle: 'Receive a weekly activity digest',
          value: prefs?.emailDigest ?? false,
          onChanged: (v) => _save((p) => p.copyWith(emailDigest: v)),
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Payment Alerts',
          subtitle: 'Payout and transaction notifications',
          value: prefs?.emailPayments ?? true,
          onChanged: (v) => _save((p) => p.copyWith(emailPayments: v)),
        ),
        const SizedBox(height: 8),
        _NotificationTile(
          title: 'Marketing',
          subtitle: 'New features and promotions',
          value: prefs?.emailMarketing ?? false,
          onChanged: (v) => _save((p) => p.copyWith(emailMarketing: v)),
        ),
        const SizedBox(height: 24),

        // Recent deliveries (delivery log)
        _SectionHeader(title: 'Recent'),
        const SizedBox(height: 12),
        if (provider.loading && provider.recent.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: CircularProgressIndicator(),
            ),
          )
        else if (provider.recent.isEmpty)
          Text(
            'No notifications yet.',
            style: AppTextStyles.tileMeta,
          )
        else
          ...provider.recent
              .take(5)
              .map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _LogTile(
                    title: entry.title,
                    subtitle:
                        '${_channelLabel(entry.channel)} · ${DateFormat('d MMM, h:mm a').format(entry.createdAt)}',
                  ),
                ),
              ),
        if (provider.error != null) ...[
          const SizedBox(height: 8),
          Text(
            provider.error!,
            style: AppTextStyles.body14.copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }

  Future<void> _save(
    NotificationPreference Function(NotificationPreference) build,
  ) async {
    final provider = context.read<NotificationProvider>();
    final current = await provider.ensurePreferences();
    if (current == null || !mounted) return;
    await provider.setPreferences(build(current));
  }

  String _channelLabel(dynamic channel) => channel.toString().split('.').last;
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

class _LogTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _LogTile({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.label14Bold),
          const SizedBox(height: 2),
          Text(subtitle, style: AppTextStyles.tileMeta),
        ],
      ),
    );
  }
}
