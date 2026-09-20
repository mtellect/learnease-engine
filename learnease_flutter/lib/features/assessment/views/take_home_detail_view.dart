import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/extensions/date_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/detail_back_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/page_header.dart';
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

    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        padding: EdgeInsets.all(context.pagePadding),
        // padding: EdgeInsets.only(
        //   bottom: context.pagePadding,
        //   left: context.pagePadding,
        //   right: context.pagePadding,
        // ),
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: Column(
          children: [
            PageHeader(
              leading: DetailBackButton(onBack: widget.onBack),
              eyebrow: 'Take-home',
              title: th.title,
              subtitle: '${th.subject} · due ${th.dueDate.shortDate}',
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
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
                ],
              ),
            ),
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
        ),
      ),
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
          Row(
            children: [
              ...List.generate(question.options.length, (i) {
                final isSelected = selected == i;
                return Expanded(
                  child: InkWell(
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
                            color: isSelected
                                ? AppColors.deepGreen
                                : AppColors.muted,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            question.options[i],
                            style: AppTextStyles.body14,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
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
