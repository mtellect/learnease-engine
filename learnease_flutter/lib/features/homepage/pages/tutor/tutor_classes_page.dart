import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/session_card.dart';

@RoutePage()
class TutorClassesPage extends StatelessWidget {
  const TutorClassesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Classes', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'All your sessions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        ...MockData.tutorSessions.map((s) => Padding(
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
            )),
      ],
    );
  }
}
