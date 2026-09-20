import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Subject picker card. At the per-subject cap (Q6) the card disables with
/// an explanatory message instead of failing at confirm time.
class SubjectCard extends StatelessWidget {
  final DemoSubject subject;
  final bool selected;
  final VoidCallback? onSelect;

  const SubjectCard({
    super.key,
    required this.subject,
    required this.selected,
    required this.onSelect,
  });

  bool get atCap => subject.demosUsed >= subject.demosMax;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: atCap ? 0.6 : 1,
      child: Card(
        color: selected ? AppColors.infoBlueSoft : null,
        child: ListTile(
          title: Text(subject.name, style: AppTextStyles.label14Bold),
          subtitle: atCap
              ? const Text(
                  'Demo limit reached — pick another subject',
                  style: AppTextStyles.tileMetaError,
                )
              : Text(
                  '${subject.demosMax - subject.demosUsed} of ${subject.demosMax} free demos left',
                  style: AppTextStyles.tileMeta,
                ),
          trailing: atCap
              ? const Icon(Icons.block, color: AppColors.error)
              : Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: selected ? AppColors.deepGreen : AppColors.dotInactive,
                ),
          onTap: atCap ? null : onSelect,
        ),
      ),
    );
  }
}
