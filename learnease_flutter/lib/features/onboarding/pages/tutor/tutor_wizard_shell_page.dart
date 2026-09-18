import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../providers/tutor/tutor_wizard_provider.dart';
import '../../widgets/wizard_step_progress.dart';
import '../../widgets/wizard_top_bar.dart';

@RoutePage()
class TutorWizardShellPage extends StatelessWidget implements AutoRouteWrapper {
  const TutorWizardShellPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GetIt.instance<TutorWizardProvider>(),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        TutorProfileRoute(),
        TutorSubjectsRoute(),
        TutorAvailabilityRoute(),
        TutorKycRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              WizardTopBar(
                title: 'Become a Tutor',
                onBack: tabsRouter.activeIndex > 0
                    ? () => tabsRouter.setActiveIndex(
                        tabsRouter.activeIndex - 1,
                      )
                    : () async {
                        final didPop = await context.router.maybePop();
                        if (!didPop && kIsWeb) {
                          await launchUrl(
                            Uri.parse('/'),
                            webOnlyWindowName: '_self',
                          );
                        }
                      },
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: context.maxContentWidth,
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            top: context.isMobile ? 14 : 20,
                          ),
                          child: WizardStepProgress(
                            labels: const [
                              'Profile',
                              'Subjects',
                              'Availability',
                              'KYC',
                            ],
                            activeIndex: tabsRouter.activeIndex,
                          ),
                        ),
                        SizedBox(height: context.isMobile ? 10 : 16),
                        Expanded(child: child),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
