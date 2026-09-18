import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

/// Bookable slot picker (30-min slots, Q6).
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
            label: Text(slot.label),
            selected: slot.id == selectedSlotId,
            onSelected: (_) => onSelect(slot),
          ),
      ],
    );
  }
}
