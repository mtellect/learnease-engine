import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/agent/agent_wizard_provider.dart';
import '../../widgets/wizard_card.dart';

@RoutePage()
class AgentWizardSubmittedPage extends StatelessWidget
    implements AutoRouteWrapper {
  const AgentWizardSubmittedPage({super.key});

  // The submitted route is a top-level sibling of the wizard shell, so the
  // shell's provider scope does not cover it. Re-expose the same singleton
  // (which still holds the submission result) here.
  @override
  Widget wrappedRoute(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GetIt.instance<AgentWizardProvider>(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentWizardProvider>();
    final result = provider.result;

    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pagePadding,
            vertical: 24,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: context.maxContentWidth,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [AppColors.deepGreen, AppColors.infoBlue],
                      ),
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Application Submitted', style: context.headingLarge),
                  const SizedBox(height: 12),
                  Text(
                    'Your agent application has been submitted for review. '
                    'We will notify you once it is approved.',
                    textAlign: TextAlign.center,
                    style: context.textStyle14.copyWith(
                      color: AppColors.inkSoft,
                    ),
                  ),
                  if (result != null) ...[
                    const SizedBox(height: 24),
                    WizardCard(
                      child: Column(
                        children: [
                          _infoRow('Application ID', result.applicationId),
                          const SizedBox(height: 8),
                          _infoRow('Status', result.status),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                  LearneaseButton(
                    label: 'Back to Home',
                    onPressed: () =>
                        context.router.replaceAll([const HomeShellRoute()]),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.body14.copyWith(color: AppColors.muted),
        ),
        Text(value, style: AppTextStyles.label14Bold),
      ],
    );
  }
}
