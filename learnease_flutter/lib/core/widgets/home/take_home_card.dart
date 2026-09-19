import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../resources/app_colors.dart';
import '../../resources/app_text_styles.dart';

class TakeHomeCard extends StatelessWidget {
  final TakeHome takeHome;
  final VoidCallback? onTap;

  const TakeHomeCard({
    super.key,
    required this.takeHome,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLate = takeHome.status == TakeHomeStatus.late;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isLate ? AppColors.error : AppColors.line,
            ),
          ),
          child: Row(
            children: [
              _TypeIcon(type: takeHome.type),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(takeHome.title, style: AppTextStyles.tileTitle),
                    const SizedBox(height: 4),
                    Text(
                      takeHome.subject,
                      style: AppTextStyles.tileMeta,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (takeHome.grade != null) ...[
                        _GradeBadge(grade: takeHome.grade!),
                        const SizedBox(width: 6),
                      ],
                      _StatusBadge(status: takeHome.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Due ${DateFormat('d MMM').format(takeHome.dueDate)}',
                    style: AppTextStyles.label13.copyWith(
                      color: isLate ? AppColors.error : AppColors.muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeIcon extends StatelessWidget {
  final TakeHomeType type;

  const _TypeIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.deepGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        type == TakeHomeType.objective
            ? Icons.quiz_outlined
            : Icons.edit_outlined,
        color: AppColors.deepGreen,
        size: 20,
      ),
    );
  }
}

class _GradeBadge extends StatelessWidget {
  final int grade;

  const _GradeBadge({required this.grade});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.goldSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$grade%',
        style: AppTextStyles.label11Bold.copyWith(color: AppColors.goldInk),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final TakeHomeStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      TakeHomeStatus.pending => ('Pending', AppColors.infoBlue),
      TakeHomeStatus.submitted => ('Submitted', AppColors.gold),
      TakeHomeStatus.graded => ('Graded', AppColors.deepGreen),
      TakeHomeStatus.late => ('Late', AppColors.error),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.label11Bold.copyWith(color: color),
      ),
    );
  }
}
