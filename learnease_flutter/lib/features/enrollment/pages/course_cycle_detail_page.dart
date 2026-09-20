import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/empty_state.dart';
import '../providers/enrollment_provider.dart';
import '../views/cycle_detail_view.dart';

/// Cycle detail as the second tab of the Courses shell. The list selects the
/// cycle, so this page reads it from [EnrollmentProvider] and returns via the
/// shell's tabs router — keeping the home nav visible.
@RoutePage()
class CourseCycleDetailPage extends StatelessWidget {
  const CourseCycleDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cycleId = context.watch<EnrollmentProvider>().cycle?.id;
    if (cycleId == null) {
      return const EmptyState(message: 'Select a cycle to view its details.');
    }
    return CycleDetailView(
      cycleId: cycleId,
      onBack: () => AutoTabsRouter.of(context).setActiveIndex(0),
    );
  }
}
