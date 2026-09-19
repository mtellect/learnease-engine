import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/mocks/mock_data.dart';
import 'package:learnease_flutter/core/models/app_session.dart';
import 'package:learnease_flutter/core/navigation/app_router.gr.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
import 'package:learnease_flutter/core/widgets/home/session_card.dart';

@RoutePage()
class TutorSchedulePage extends StatelessWidget {
  const TutorSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Schedule', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Your upcoming sessions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        ...MockData.tutorSessions.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(
                session: s,
                onTap: s.status == SessionStatus.live
                    ? () => context.router.push(WhiteboardShellRoute(sessionId: s.id))
                    : null,
                trailing: s.status == SessionStatus.live
                    ? const Text('Join')
                    : null,
              ),
          ),
        ),
      ],
    );
  }
}
