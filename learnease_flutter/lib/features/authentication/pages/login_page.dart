import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/navigation/back_navigation.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/startup/startup_service.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/learnease_text_field.dart';
import '../../../features/onboarding/widgets/wizard_top_bar.dart';
import '../providers/login_provider.dart';
import '../services/i_auth_service.dart';

@RoutePage()
class LoginPage extends StatelessWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(getIt<IAuthService>()),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: Column(
        children: [
          WizardTopBar(
            onBack: () => onBackPressed(context),
            title: 'Log in',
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
                  child: const _LoginCard(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginCard extends StatefulWidget {
  const _LoginCard();

  @override
  State<_LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<_LoginCard> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LoginProvider>();

    return Container(
      width: 420,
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
                  'assets/images/learnease-logo.jpg',
                  width: 36,
                  height: 36,
                ),
              ),
              const SizedBox(width: 12),
              Text('Welcome back', style: context.headingLarge),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Sign in to your Learnease account.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 28),
          LearneaseTextField(
            label: 'Email',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            onChanged: provider.updateEmail,
          ),
          const SizedBox(height: 16),
          LearneaseTextField(
            label: 'Password',
            controller: _passwordController,
            onChanged: provider.updatePassword,
          ),
          if (provider.error != null) ...[
            const SizedBox(height: 12),
            Text(
              provider.error!,
              style: context.textStyle14.copyWith(color: AppColors.error),
            ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: LearneaseButton(
              label: provider.loading ? 'Signing in...' : 'Log in',
              onPressed: provider.canSubmit ? () => _submit(context) : null,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: TextButton(
              onPressed: () {},
              child: Text(
                "Don't have an account? Join as tutor or agent",
                style: context.textStyle14.copyWith(color: AppColors.deepGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    await context.read<LoginProvider>().submit();
    if (!context.mounted) return;
    final result = context.read<LoginProvider>().result;
    if (result != null) {
      switch (result.role) {
        case 'tutor':
          context.router.replaceAll([const TutorHomeRoute()]);
        case 'agent':
          context.router.replaceAll([const AgentHomeRoute()]);
        default:
          context.router.replaceAll([const HomeRoute()]);
      }
    }
  }
}
