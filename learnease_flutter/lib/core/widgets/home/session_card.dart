import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../resources/app_colors.dart';
import '../../resources/app_text_styles.dart';

class SessionCard extends StatelessWidget {
  final ClassSession session;
  final VoidCallback? onTap;
  final Widget? trailing;

  const SessionCard({
    super.key,
    required this.session,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isLive = session.status == SessionStatus.live;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isLive ? AppColors.deepGreen : AppColors.line,
            ),
          ),
          child: Row(
            children: [
              _StatusDot(status: session.status),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(session.subject, style: AppTextStyles.tileTitle),
                    const SizedBox(height: 4),
                    Text(
                      '${session.tutorName} · ${session.durationMinutes} min',
                      style: AppTextStyles.tileMeta,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    DateFormat('EEE d MMM').format(session.scheduledAt),
                    style: AppTextStyles.label13Bold,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('h:mm a').format(session.scheduledAt),
                    style: AppTextStyles.tileMeta,
                  ),
                ],
              ),
              if (trailing != null) ...[
                const SizedBox(width: 12),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  final SessionStatus status;

  const _StatusDot({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      SessionStatus.live => AppColors.deepGreen,
      SessionStatus.upcoming => AppColors.infoBlue,
      SessionStatus.completed => AppColors.muted,
      SessionStatus.cancelled => AppColors.error,
    };

    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
