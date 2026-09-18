import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../authentication/providers/authentication_provider.dart';
import 'admin_shell_home_page.dart';
import 'agent_home_page.dart';
import 'agent_shell_home_page.dart';
import 'student_home_page.dart';
import 'student_shell_home_page.dart';
import 'tutor_home_page.dart';
import 'tutor_shell_home_page.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthenticationProvider>();
    final role = auth.role;

    return switch (role) {
      UserRole.admin => AdminShellHomePage(),
      UserRole.tutor => TutorShellHomePage(
        child: const TutorHomePage(),
      ),
      UserRole.agent => AgentShellHomePage(
        child: const AgentHomePage(),
      ),
      UserRole.student || null => StudentShellHomePage(
        child: const StudentHomePage(),
      ),
    };
  }
}
