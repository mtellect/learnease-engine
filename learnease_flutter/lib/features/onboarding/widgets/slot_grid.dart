import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Bookable slot picker (30-min slots, Q6). Uses Material ChoiceChip
/// styled through the app theme + AppColors.
class SlotGrid extends StatelessWidget {
  final List<DemoSlot> slots;
  final String? selectedSlotId;
  final ValueChanged<DemoSlot> onSelect;

  const SlotGrid({
    super.key,
    required this.slots,
    required this.selectedSlotId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final slot in slots)
          ChoiceChip(
            label: Text(slot.label, style: AppTextStyles.chipText),
            selected: slot.id == selectedSlotId,
            selectedColor: AppColors.deepGreen,
            backgroundColor: AppColors.surface,
            side: BorderSide(
              color: slot.id == selectedSlotId
                  ? AppColors.deepGreen
                  : AppColors.line,
            ),
            labelStyle: AppTextStyles.chipText.copyWith(
              color: slot.id == selectedSlotId
                  ? AppColors.surface
                  : AppColors.ink,
            ),
            checkmarkColor: AppColors.surface,
            onSelected: (_) => onSelect(slot),
          ),
      ],
    );
  }
}
