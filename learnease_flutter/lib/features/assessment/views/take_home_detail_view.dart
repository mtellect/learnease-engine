import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../providers/assessment_provider.dart';

/// Shared take-home detail UI: objective questions, submission, feedback
/// (POC ch.7.1).
///
/// Route-agnostic — rendered by [TakeHomeDetailPage] and nested under the
/// student Homework tab, so the home nav stays visible.
class TakeHomeDetailView extends StatefulWidget {
  final String takeHomeId;

  /// Back handler. Defaults to popping the ambient router; the homework tab
  /// passes a callback that returns to its list so the home nav stays put.
  final VoidCallback? onBack;

  const TakeHomeDetailView({
    super.key,
    required this.takeHomeId,
    this.onBack,
  });

  @override
  State<TakeHomeDetailView> createState() => _TakeHomeDetailViewState();
}

class _TakeHomeDetailViewState extends State<TakeHomeDetailView> {
  List<int?> _answers = const [];
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssessmentProvider>().loadDetail(widget.takeHomeId);
    });
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    try {
      final answers = _answers.map((a) => a ?? -1).toList();
      await context.read<AssessmentProvider>().submitTakeHome(
        widget.takeHomeId,
        answers,
        null,
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssessmentProvider>();
    final detail = provider.detail;

    if (provider.loading && detail == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (detail == null) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Take-home unavailable',
        message: provider.error ?? 'This take-home could not be loaded.',
      );
    }

    final th = detail.takeHome;
    final submission = provider.submission;
    if (_answers.length != detail.questions.length) {
      _answers = List<int?>.filled(detail.questions.length, null);
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _ViewHeader(title: 'Take-home', onBack: widget.onBack),
        const SizedBox(height: 16),
        Text(th.title, style: AppTextStyles.topBarTitle),
        const SizedBox(height: 4),
        Text(
          '${th.subject} · due ${DateFormat('d MMM').format(th.dueDate)}',
          style: AppTextStyles.tileMeta,
        ),
        const SizedBox(height: 20),
        if (submission?.autoGrade != null)
          _ResultBanner(grade: submission!.autoGrade!),
        if (th.feedback != null) ...[
          const SizedBox(height: 12),
          _FeedbackCard(feedback: th.feedback!),
        ],
        const SizedBox(height: 8),
        ...List.generate(detail.questions.length, (i) {
          final q = detail.questions[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _QuestionCard(
              index: i + 1,
              question: q,
              selected: _answers[i],
              enabled: submission == null,
              onSelected: (v) => setState(() => _answers[i] = v),
            ),
          );
        }),
        const SizedBox(height: 8),
        if (submission == null)
          LearneaseButton(
            label: 'Submit',
            isLoading: _submitting,
            isEnabled: !_answers.contains(null),
            onPressed: _answers.contains(null) ? null : _submit,
          )
        else
          const EmptyState(
            icon: Icons.check_circle_outline,
            title: 'Submitted',
            message: 'Your answers are in. Nice work!',
          ),
      ],
    );
  }
}

/// In-body header (back + title) so the view nests cleanly under the home
/// shell without adding a second AppBar.
class _ViewHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const _ViewHeader({required this.title, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onBack ?? () => context.router.maybePop(),
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
        ),
        const SizedBox(width: 4),
        Text(title, style: AppTextStyles.topBarTitle),
      ],
    );
  }
}

class _QuestionCard extends StatelessWidget {
  final int index;
  final TakeHomeQuestion question;
  final int? selected;
  final bool enabled;
  final ValueChanged<int> onSelected;

  const _QuestionCard({
    required this.index,
    required this.question,
    required this.selected,
    required this.enabled,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$index. ${question.prompt}', style: AppTextStyles.tileTitle),
          const SizedBox(height: 8),
          ...List.generate(question.options.length, (i) {
            final isSelected = selected == i;
            return InkWell(
              onTap: enabled ? () => onSelected(i) : null,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      size: 20,
                      color: isSelected ? AppColors.deepGreen : AppColors.muted,
                    ),
                    const SizedBox(width: 10),
                    Text(question.options[i], style: AppTextStyles.body14),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ResultBanner extends StatelessWidget {
  final int grade;

  const _ResultBanner({required this.grade});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.grade_outlined, color: AppColors.deepGreen),
          const SizedBox(width: 10),
          Text('Auto-graded: $grade%', style: AppTextStyles.tileTitle),
        ],
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  final String feedback;

  const _FeedbackCard({required this.feedback});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.rate_review_outlined, color: AppColors.deepGreen),
          const SizedBox(width: 10),
          Expanded(child: Text(feedback, style: AppTextStyles.body14)),
        ],
      ),
    );
  }
}
