import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';

/// Agent Payments tab shell: revenue + the double-entry ledger as nested tabs
/// (no tab bar), so the home nav stays visible.
@RoutePage()
class AgentPaymentsShellPage extends StatelessWidget {
  const AgentPaymentsShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        AgentPaymentsRoute(),
        LedgerRoute(),
        // AgentReportsRoute(),
      ],
      builder: (context, child) => child,
    );
  }
}
