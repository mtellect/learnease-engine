import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../authentication/providers/authentication_provider.dart';
import 'agent_home_page.dart';
import 'student_home_page.dart';
import 'tutor_home_page.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthenticationProvider>();
    final role = auth.role;

    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset('assets/images/learnease-logo.jpg'),
          ),
        ),
        title: const Text('Learnease'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: _buildBody(role),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(UserRole? role) {
    switch (role) {
      case UserRole.tutor:
        return const TutorHomePage();
      case UserRole.agent:
        return const AgentHomePage();
      case UserRole.student:
      case null:
        return const StudentHomePage();
    }
  }
}
