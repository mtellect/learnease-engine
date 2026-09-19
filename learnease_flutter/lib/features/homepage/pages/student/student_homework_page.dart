import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/take_home.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/take_home_card.dart';

@RoutePage()
class StudentHomeworkPage extends StatefulWidget {
  const StudentHomeworkPage({super.key});

  @override
  State<StudentHomeworkPage> createState() => _StudentHomeworkPageState();
}

class _StudentHomeworkPageState extends State<StudentHomeworkPage> {
  TakeHomeStatus? _selectedFilter;

  List<TakeHome> get _filteredHomework {
    final all = MockData.studentTakeHomes;
    if (_selectedFilter == null) return all;
    return all.where((th) => th.status == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final homework = _filteredHomework;

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Homework', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Assignments and quizzes from your tutors',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        _FilterChipRow(
          selectedFilter: _selectedFilter,
          onSelected: (status) {
            setState(() => _selectedFilter = status);
          },
        ),
        const SizedBox(height: 20),
        if (homework.isEmpty)
          _EmptyState()
        else
          ...homework.map(
            (th) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TakeHomeCard(takeHome: th),
            ),
          ),
      ],
    );
  }
}

class _FilterChipRow extends StatelessWidget {
  final TakeHomeStatus? selectedFilter;
  final ValueChanged<TakeHomeStatus?> onSelected;

  const _FilterChipRow({
    required this.selectedFilter,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filters = <(String label, TakeHomeStatus?)>[
      ('All', null),
      ('Pending', TakeHomeStatus.pending),
      ('Graded', TakeHomeStatus.graded),
      ('Late', TakeHomeStatus.late),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter.$2;
        return ChoiceChip(
          label: Text(
            filter.$1,
            style: AppTextStyles.chipText.copyWith(
              color: isSelected ? Colors.white : AppColors.ink,
            ),
          ),
          selected: isSelected,
          selectedColor: AppColors.deepGreen,
          backgroundColor: AppColors.surface,
          side: BorderSide(
            color: isSelected ? AppColors.deepGreen : AppColors.line,
          ),
          onSelected: (_) => onSelected(filter.$2),
        );
      }).toList(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 56,
              color: AppColors.muted,
            ),
            const SizedBox(height: 16),
            Text(
              'No homework yet',
              style: AppTextStyles.tileTitle,
            ),
            const SizedBox(height: 8),
            Text(
              'Your tutor will assign work soon.',
              style: AppTextStyles.body14.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
