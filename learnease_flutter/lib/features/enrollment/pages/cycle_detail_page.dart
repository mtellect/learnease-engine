import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../views/cycle_detail_view.dart';

/// Root cycle detail (funnel / cross-shell). Renders the shared
/// [CycleDetailView]; the shell-nested variants keep the home nav visible.
@RoutePage()
class CycleDetailPage extends StatelessWidget {
  final String cycleId;

  const CycleDetailPage({super.key, @pathParam required this.cycleId});

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: CycleDetailView(cycleId: cycleId));
}
