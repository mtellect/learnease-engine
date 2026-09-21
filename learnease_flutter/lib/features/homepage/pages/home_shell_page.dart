import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';

/// Top-level shell — switches between role-based home shells.
@RoutePage()
class HomeShellPage extends StatelessWidget {
  const HomeShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        StudentHomeRoute(),
        TutorHomeRoute(),
        AgentHomeRoute(),
        AdminHomeRoute(),
      ],
      builder: (context, child) {
        final auth = context.watch<AuthenticationProvider>();
        final role = auth.role;
        final tabsRouter = AutoTabsRouter.of(context);

        // Navigate to the correct tab based on role
        final targetIndex = _roleToIndex(role);
        if (tabsRouter.activeIndex != targetIndex) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            tabsRouter.setActiveIndex(targetIndex);
          });
        }

        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: child,
        );
      },
    );
  }

  int _roleToIndex(UserRole? role) {
    return switch (role) {
      // Observers land on the student home (view-only); they never publish.
      UserRole.student || UserRole.observer || null => 0,
      UserRole.tutor => 1,
      UserRole.agent => 2,
      UserRole.admin => 3,
    };
  }
}
