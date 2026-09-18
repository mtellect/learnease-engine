import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/startup/startup_service.dart';
import '../providers/demo_wizard_provider.dart';
import '../services/i_demo_service.dart';
import '../widgets/wizard_step_progress.dart';
import '../widgets/wizard_top_bar.dart';

/// Shell for the Step-1 booking wizard (KYC-flow pattern).
///
/// Provides a fresh [DemoWizardProvider] per journey via [wrappedRoute] and
/// renders shared chrome (branded top bar + step progress) around the tab
/// child. Steps switch programmatically only — no swipe — so slot/tutor
/// order and per-step validation always hold. Terminal pages (booked,
/// result) live outside this shell.
@RoutePage()
class DemoWizardShellPage extends StatelessWidget
    implements AutoRouteWrapper {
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
        TutorPickRoute(),
        SlotRoute(),
        ConfirmDemoRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          backgroundColor: const Color(0xFFF8FDF9),
          body: Column(
            children: [
              WizardTopBar(
                title: 'Book a free demo',
                onBack: tabsRouter.activeIndex > 0
                    ? () => tabsRouter.setActiveIndex(
                          tabsRouter.activeIndex - 1,
                        )
                    : () => context.router.maybePop(),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: WizardStepProgress(
                  activeIndex: tabsRouter.activeIndex,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(child: child),
            ],
          ),
        );
      },
    );
  }
}
