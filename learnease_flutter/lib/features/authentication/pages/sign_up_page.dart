import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/navigation/back_navigation.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../features/onboarding/widgets/wizard_top_bar.dart';

@RoutePage()
class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: Column(
        children: [
          WizardTopBar(
            onBack: () => onBackPressed(context),
            title: 'Sign up',
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: context.maxContentWidth,
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.pagePadding,
                    vertical: 32,
                  ),
                  child: _RolePicker(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RolePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 480,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepGreen.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  AppAssets.logo,
                  width: 36,
                  height: 36,
                ),
              ),
              const SizedBox(width: 12),
              Text('Join Learnease', style: AppTextStyles.h1Desktop),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'How would you like to use Learnease?',
            style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 28),
          _RoleCard(
            icon: Icons.school_outlined,
            title: 'Student',
            description: 'Browse classes and book free demos',
            onTap: () => context.router.replaceAll([const HomeShellRoute()]),
          ),
          const SizedBox(height: 12),
          _RoleCard(
            icon: Icons.person_outline,
            title: 'Tutor',
            description: 'Teach classes and manage your schedule',
            onTap: () =>
                context.router.replaceAll([const TutorWizardShellRoute()]),
          ),
          const SizedBox(height: 12),
          _RoleCard(
            icon: Icons.business_outlined,
            title: 'Agent',
            description: 'Run an academy and manage tutors',
            onTap: () =>
                context.router.replaceAll([const AgentWizardShellRoute()]),
          ),
          const SizedBox(height: 24),
          Center(
            child: TextButton(
              onPressed: () => context.router.push(const LoginRoute()),
              child: Text(
                'Already have an account? Log in',
                style: AppTextStyles.body14.copyWith(
                  color: AppColors.deepGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.deepGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.deepGreen, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.label14Bold),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: AppTextStyles.body14.copyWith(
                        color: AppColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
