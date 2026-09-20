import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/date_ext.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/filter_chips.dart';
import '../../../../core/widgets/home/take_home_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../assessment/providers/assessment_provider.dart';
import '../../providers/student/student_home_provider.dart';

@RoutePage()
class StudentHomeworkPage extends StatefulWidget {
  const StudentHomeworkPage({super.key});

  @override
  State<StudentHomeworkPage> createState() => _StudentHomeworkPageState();
}

class _StudentHomeworkPageState extends State<StudentHomeworkPage> {
  final _scrollController = ScrollController();
  static const _bucketOrder = ['Overdue', 'Due soon', 'Later', 'Graded'];

  @override
  void initState() {
    super.initState();
    context.read<StudentHomeProvider>().loadTakeHomes();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<StudentHomeProvider>().loadMoreTakeHomes();
    }
  }

  void _onFilterSelected(TakeHomeStatus? status) {
    context.read<StudentHomeProvider>().setTakeHomeQuery(status: status);
  }

  // Client-side bucketing of the server-filtered page (display only;
  // due-date math stays a view concern until a bucketed endpoint lands).
  String _bucketFor(TakeHome th, DateTime now) {
    if (th.status == TakeHomeStatus.graded) return 'Graded';
    if (th.status == TakeHomeStatus.late || th.dueDate.isBefore(now.dateOnly)) {
      return 'Overdue';
    }
    if (th.dueDate.difference(now).inDays <= 3) return 'Due soon';
    return 'Later';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentHomeProvider>();

    if (provider.loading && provider.takeHomes.isEmpty) {
      return const LoadingView();
    }
    if (provider.error != null && provider.takeHomes.isEmpty) {
      return ErrorView(
        message: provider.error!,
        onRetry: () => context.read<StudentHomeProvider>().loadTakeHomes(),
      );
    }

    // Server-filtered items + server-computed counts (one round-trip).
    final selectedFilter = provider.takeHomeStatus;
    final counts = provider.takeHomeCounts;
    final homework = provider.takeHomes;
    final now = DateTime.now();
    final openCount = counts?.openCount ?? 0;

    final Map<String, List<TakeHome>> grouped = {};
    if (selectedFilter == null) {
      for (final th in homework) {
        grouped.putIfAbsent(_bucketFor(th, now), () => []).add(th);
      }
    }

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          controller: _scrollController,
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '$openCount open',
              title: 'Homework',
              subtitle: 'Assignments and quizzes from your tutors',
              bottom: FilterChips<TakeHomeStatus?>(
                options: [
                  ('All (${counts?.total ?? 0})', null),
                  ('Pending (${counts?.pending ?? 0})', TakeHomeStatus.pending),
                  ('Graded (${counts?.graded ?? 0})', TakeHomeStatus.graded),
                  ('Late (${counts?.late ?? 0})', TakeHomeStatus.late),
                ],
                selected: selectedFilter,
                onSelected: _onFilterSelected,
              ),
            ),
            const SizedBox(height: 20),
            if (homework.isEmpty)
              const EmptyState(
                icon: Icons.assignment_outlined,
                title: 'No homework here',
                message: 'Your tutor will assign work soon.',
              )
            else if (grouped.isEmpty)
              ...homework.map(
                (th) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HoverLift(
                    child: TakeHomeCard(
                      takeHome: th,
                      onTap: () {
                        context.read<AssessmentProvider>().selectTakeHome(
                          th.id,
                        );
                        AutoTabsRouter.of(context).setActiveIndex(1);
                      },
                    ),
                  ),
                ),
              )
            else
              for (final bucket in _bucketOrder)
                if (grouped.containsKey(bucket)) ...[
                  SectionLabel('$bucket (${grouped[bucket]!.length})'),
                  const SizedBox(height: 12),
                  ...grouped[bucket]!.map(
                    (th) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: HoverLift(
                        child: TakeHomeCard(
                          takeHome: th,
                          onTap: () {
                            context.read<AssessmentProvider>().selectTakeHome(
                              th.id,
                            );
                            AutoTabsRouter.of(context).setActiveIndex(1);
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
            if (provider.takeHomesHasMore)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }
}
