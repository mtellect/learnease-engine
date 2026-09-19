import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/take_home.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/filter_chips.dart';
import '../../../../core/widgets/home/take_home_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/section_label.dart';

@RoutePage()
class StudentHomeworkPage extends StatefulWidget {
  const StudentHomeworkPage({super.key});

  @override
  State<StudentHomeworkPage> createState() => _StudentHomeworkPageState();
}

class _StudentHomeworkPageState extends State<StudentHomeworkPage> {
  TakeHomeStatus? _selectedFilter;

  static const _bucketOrder = ['Overdue', 'Due soon', 'Later', 'Graded'];

  List<TakeHome> get _filteredHomework {
    final all = MockData.studentTakeHomes;
    if (_selectedFilter == null) return all;
    return all.where((th) => th.status == _selectedFilter).toList();
  }

  int _countFor(TakeHomeStatus? status) {
    if (status == null) return MockData.studentTakeHomes.length;
    return MockData.studentTakeHomes.where((th) => th.status == status).length;
  }

  String _bucketFor(TakeHome th, DateTime now) {
    if (th.status == TakeHomeStatus.graded) return 'Graded';
    final today = DateTime(now.year, now.month, now.day);
    if (th.status == TakeHomeStatus.late || th.dueDate.isBefore(today)) {
      return 'Overdue';
    }
    if (th.dueDate.difference(now).inDays <= 3) return 'Due soon';
    return 'Later';
  }

  @override
  Widget build(BuildContext context) {
    final homework = _filteredHomework;
    final now = DateTime.now();
    final openCount = MockData.studentTakeHomes
        .where(
          (th) =>
              th.status == TakeHomeStatus.pending ||
              th.status == TakeHomeStatus.late,
        )
        .length;

    final Map<String, List<TakeHome>> grouped = {};
    if (_selectedFilter == null) {
      for (final th in homework) {
        grouped.putIfAbsent(_bucketFor(th, now), () => []).add(th);
      }
    }

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '$openCount open',
              title: 'Homework',
              subtitle: 'Assignments and quizzes from your tutors',
              bottom: FilterChips<TakeHomeStatus?>(
                options: [
                  ('All (${_countFor(null)})', null),
                  (
                    'Pending (${_countFor(TakeHomeStatus.pending)})',
                    TakeHomeStatus.pending,
                  ),
                  (
                    'Graded (${_countFor(TakeHomeStatus.graded)})',
                    TakeHomeStatus.graded,
                  ),
                  (
                    'Late (${_countFor(TakeHomeStatus.late)})',
                    TakeHomeStatus.late,
                  ),
                ],
                selected: _selectedFilter,
                onSelected: (status) {
                  setState(() => _selectedFilter = status);
                },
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
                  child: HoverLift(child: TakeHomeCard(takeHome: th)),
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
                      child: HoverLift(child: TakeHomeCard(takeHome: th)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
          ],
        ),
      ),
    );
  }
}
