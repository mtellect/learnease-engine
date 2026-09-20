import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../assessment/providers/assessment_provider.dart';
import '../../../rating/providers/rating_provider.dart';
import '../../providers/tutor/tutor_home_provider.dart';

/// Tutor grading queue: take-homes to grade + tutor rating summary
/// (POC ch.7.1 / 7.2).
@RoutePage()
class TutorGradingPage extends StatefulWidget {
  const TutorGradingPage({super.key});

  @override
  State<TutorGradingPage> createState() => _TutorGradingPageState();
}

class _TutorGradingPageState extends State<TutorGradingPage> {
  static const _tutorId = 'tutor-jane';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TutorHomeProvider>().loadAll();
      context.read<RatingProvider>().loadTutorRatings(_tutorId);
    });
  }

  Future<void> _grade(TakeHome takeHome) async {
    final gradeController = TextEditingController(text: '85');
    final feedbackController = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Grade “${takeHome.title}”'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: gradeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Grade (%)'),
            ),
            TextField(
              controller: feedbackController,
              decoration: const InputDecoration(labelText: 'Feedback'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != true || !mounted) return;
    final grade = int.tryParse(gradeController.text.trim()) ?? 0;
    await context.read<AssessmentProvider>().gradeTakeHome(
      takeHome.id,
      grade,
      feedbackController.text.trim(),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Grade saved.')));
  }

  @override
  Widget build(BuildContext context) {
    final tutor = context.watch<TutorHomeProvider>();
    final rating = context.watch<RatingProvider>().tutorSummary;
    final takeHomes = tutor.takeHomes;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${takeHomes.length} to grade',
              title: 'Grading',
              subtitle: 'Take-homes awaiting your review',
            ),
            const SizedBox(height: 20),
            if (rating != null) ...[
              _RatingsCard(summary: rating),
              const SizedBox(height: 20),
            ],
            if (tutor.loading && takeHomes.isEmpty)
              const Center(child: CircularProgressIndicator())
            else if (takeHomes.isEmpty)
              const EmptyState(
                icon: Icons.assignment_turned_in_outlined,
                title: 'Nothing to grade',
                message: 'Submitted take-homes will appear here.',
              )
            else
              ...takeHomes.map(
                (th) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _GradingCard(
                      takeHome: th,
                      onGrade: () => _grade(th),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RatingsCard extends StatelessWidget {
  final RatingSummary summary;

  const _RatingsCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
        boxShadow: AppShadows.shadowSm,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                summary.average.toStringAsFixed(1),
                style: AppTextStyles.topBarTitle,
              ),
              const SizedBox(height: 4),
              Text(
                '${summary.count} ratings',
                style: AppTextStyles.tileMeta,
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: AppColors.gold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Aggregate across classes and cycles',
                    style: AppTextStyles.tileMeta,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GradingCard extends StatelessWidget {
  final TakeHome takeHome;
  final VoidCallback onGrade;

  const _GradingCard({required this.takeHome, required this.onGrade});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
          boxShadow: AppShadows.shadowSm,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(takeHome.title, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 2),
                  Text(
                    '${takeHome.subject} · due '
                    '${DateFormat('d MMM').format(takeHome.dueDate)}',
                    style: AppTextStyles.tileMeta,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: onGrade,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.deepGreen,
                foregroundColor: Colors.white,
              ),
              child: const Text('Grade'),
            ),
          ],
        ),
      ),
    );
  }
}
