import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/empty_state.dart';
import '../providers/assessment_provider.dart';
import '../views/take_home_detail_view.dart';

/// Take-home detail as the second tab of the Homework shell. The list selects
/// the take-home, so this page reads it from [AssessmentProvider] and returns
/// via the shell's tabs router — keeping the home nav visible.
@RoutePage()
class StudentTakeHomeDetailPage extends StatelessWidget {
  const StudentTakeHomeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final id = context.watch<AssessmentProvider>().selectedTakeHomeId;
    if (id == null) {
      return const EmptyState(
        message: 'Select a take-home to view its details.',
      );
    }
    return TakeHomeDetailView(
      takeHomeId: id,
      onBack: () => AutoTabsRouter.of(context).setActiveIndex(0),
    );
  }
}
