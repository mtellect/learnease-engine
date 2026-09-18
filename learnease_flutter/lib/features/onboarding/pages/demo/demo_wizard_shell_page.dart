import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/startup/startup_service.dart';
import '../../providers/demo/demo_wizard_provider.dart';
import '../../services/i_demo_service.dart';
import '../../widgets/wizard_step_progress.dart';
import '../../widgets/wizard_top_bar.dart';

/// Shell for the Step-1 booking wizard (KYC-flow pattern).
@RoutePage()
class DemoWizardShellPage extends StatelessWidget implements AutoRouteWrapper {
  const DemoWizardShellPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DemoWizardProvider(getIt<IDemoService>()),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        ChildSubjectRoute(),
        SlotRoute(),
        ConfirmDemoRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              WizardTopBar(
                title: 'Book a free demo',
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
                            activeIndex: tabsRouter.activeIndex,
                            labels: const [
                              'Child & subject',
                              'Time',
                              'Confirm',
                            ],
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
