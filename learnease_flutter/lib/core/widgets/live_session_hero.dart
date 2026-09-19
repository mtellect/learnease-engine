import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';

import '../navigation/app_router.gr.dart';
import '../resources/app_colors.dart';
import '../resources/app_shadows.dart';
import '../resources/app_text_styles.dart';

/// Landing-style gradient hero for the live / next class.
///
/// Shared by student Today and tutor Schedule.
class LiveSessionHero extends StatelessWidget {
  final ClassSession session;
  final bool isLive;

  const LiveSessionHero({super.key, required this.session, this.isLive = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF18603F), AppColors.brandDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.shadowLg,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isLive
                              ? AppColors.gold
                              : AppColors.infoBlueSoft,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isLive ? 'LIVE NOW' : 'UP NEXT',
                        style: AppTextStyles.label11Bold.copyWith(
                          color: Colors.white,
                          letterSpacing: 0.08,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  session.subject,
                  style: AppTextStyles.h1Desktop.copyWith(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.tutorName} · ${session.durationMinutes} min · ${DateFormat('h:mm a').format(session.scheduledAt)}',
                  style: AppTextStyles.body14.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          FilledButton(
            onPressed: () => context.router.push(
              WhiteboardShellRoute(sessionId: session.id),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.deepGreen,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
            child: Text(isLive ? 'Join' : 'Details'),
          ),
        ],
      ),
    );
  }
}

/// Compact Join pill used as [SessionCard] trailing content.
class JoinSessionButton extends StatelessWidget {
  final String sessionId;

  const JoinSessionButton({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () =>
          context.router.push(WhiteboardShellRoute(sessionId: sessionId)),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.deepGreen,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: const Text('Join'),
    );
  }
}
