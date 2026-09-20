import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_label.dart';
import '../../assessment/providers/assessment_provider.dart';
import '../providers/enrollment_provider.dart';

/// Shared cycle-detail UI (POC ch.4): subject lines, lock state, progress,
/// attendance and lifecycle actions.
///
/// Route-agnostic — rendered by [CycleDetailPage] (root/funnel),
/// `StudentCycleDetailPage` and `AgentCycleDetailPage`. Back navigation uses
/// the ambient router, so it works both nested (nav stays visible) and at root.
class CycleDetailView extends StatefulWidget {
  final String cycleId;

  /// Back handler. Defaults to popping the ambient router; host tabs pass a
  /// callback that returns to their list so the home nav stays put.
  final VoidCallback? onBack;

  const CycleDetailView({super.key, required this.cycleId, this.onBack});

  @override
  State<CycleDetailView> createState() => _CycleDetailViewState();
}

class _CycleDetailViewState extends State<CycleDetailView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EnrollmentProvider>().loadCycle(widget.cycleId);
      context.read<AssessmentProvider>().loadProgress(widget.cycleId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EnrollmentProvider>();
    final cycle = provider.cycle;

    if (provider.loading && cycle == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (cycle == null) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Cycle unavailable',
        message: provider.error ?? 'This cycle could not be loaded.',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _ViewHeader(title: 'Cycle', onBack: widget.onBack),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cycle.childName, style: AppTextStyles.topBarTitle),
                  const SizedBox(height: 4),
                  Text(
                    '${DateFormat('d MMM').format(cycle.startDate)} → '
                    '${DateFormat('d MMM yyyy').format(cycle.endDate)}',
                    style: AppTextStyles.tileMeta,
                  ),
                ],
              ),
            ),
            _StatusBadge(status: cycle.status),
          ],
        ),
        const SizedBox(height: 16),
        if (cycle.locked)
          _Banner(
            icon: Icons.lock_outline,
            text:
                'Cycle locked while active. Subjects can only change '
                'next cycle.',
          ),
        if (cycle.locked) const SizedBox(height: 16),
        const SectionLabel('Subject lines'),
        const SizedBox(height: 8),
        ...cycle.subjectLines.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _SubjectLineCard(line: line),
          ),
        ),
        const SizedBox(height: 8),
        const SectionLabel('Progress'),
        const SizedBox(height: 8),
        _ProgressCard(progress: context.watch<AssessmentProvider>().progress),
        const SizedBox(height: 16),
        const SectionLabel('Attendance'),
        const SizedBox(height: 8),
        _AttendanceSummary(records: provider.attendance),
        const SizedBox(height: 24),
        _Actions(provider: provider, cycle: cycle),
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

class _Actions extends StatelessWidget {
  final EnrollmentProvider provider;
  final Cycle cycle;

  const _Actions({required this.provider, required this.cycle});

  @override
  Widget build(BuildContext context) {
    switch (cycle.status) {
      case CycleStatus.active:
        return LearneaseButton(
          label: 'Complete cycle',
          onPressed: () async {
            await provider.completeCycle();
          },
        );
      case CycleStatus.completed:
        return LearneaseButton(
          label: 'Offer free retake',
          onPressed: () async {
            await provider.requestRetake();
          },
        );
      case CycleStatus.retakeOffered:
        // approveRetake swaps provider.cycle to the fresh clone, so the view
        // re-renders in place — no route navigation needed.
        return LearneaseButton(
          label: 'Approve retake',
          onPressed: () async {
            await provider.approveRetake();
          },
        );
      case CycleStatus.pending:
        return const SizedBox.shrink();
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final CycleStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      CycleStatus.pending => ('Pending', AppColors.goldInk),
      CycleStatus.active => ('Active', AppColors.deepGreen),
      CycleStatus.completed => ('Completed', AppColors.muted),
      CycleStatus.retakeOffered => ('Retake offered', AppColors.infoBlueDeep),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.label11Bold.copyWith(color: color),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Banner({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.deepGreen),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectLineCard extends StatelessWidget {
  final SubjectLine line;

  const _SubjectLineCard({required this.line});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(line.subject, style: AppTextStyles.tileTitle),
                const SizedBox(height: 4),
                Text(
                  '${line.tutorName} · ${line.daysPerWeek}x/week · '
                  '${line.sessionCount} sessions',
                  style: AppTextStyles.tileMeta,
                ),
              ],
            ),
          ),
          Text(
            '₦${line.parentPrice.toStringAsFixed(0)}',
            style: AppTextStyles.tileTitle,
          ),
        ],
      ),
    );
  }
}

class _AttendanceSummary extends StatelessWidget {
  final List<SessionAttendance> records;

  const _AttendanceSummary({required this.records});

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Text('No attendance yet.', style: AppTextStyles.tileMeta);
    }
    final present = records
        .where((r) => r.status == AttendanceStatus.present)
        .length;
    final late = records.where((r) => r.status == AttendanceStatus.late).length;
    final absent = records
        .where((r) => r.status == AttendanceStatus.absent)
        .length;
    final pct = ((present + late) / records.length * 100).round();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$pct% attended', style: AppTextStyles.tileTitle),
          Text(
            '$present present · $late late · $absent absent',
            style: AppTextStyles.tileMeta,
          ),
        ],
      ),
    );
  }
}

/// Cycle progress dashboard card (POC ch.7.3).
class _ProgressCard extends StatelessWidget {
  final CycleProgress? progress;

  const _ProgressCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final p = progress;
    if (p == null) {
      return Text('Loading progress…', style: AppTextStyles.tileMeta);
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${p.sessionsDone} done · ${p.sessionsLeft} left',
                style: AppTextStyles.tileTitle,
              ),
              Text(
                'Avg ${p.averageGrade.toStringAsFixed(0)}%',
                style: AppTextStyles.tileMeta,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ProgressBar(label: 'Attendance', value: p.attendancePct),
          const SizedBox(height: 8),
          _ProgressBar(label: 'Take-homes', value: p.takeHomePct),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final String label;
  final double value;

  const _ProgressBar({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(label, style: AppTextStyles.tileMeta),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: (value / 100).clamp(0, 1),
              minHeight: 8,
              backgroundColor: AppColors.line,
              color: AppColors.deepGreen,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${value.toStringAsFixed(0)}%',
          style: AppTextStyles.label13,
        ),
      ],
    );
  }
}
