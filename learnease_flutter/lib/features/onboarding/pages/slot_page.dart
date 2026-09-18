import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/wizard_card.dart';
import '../widgets/wizard_eyebrow.dart';

/// Step 3: pick a 30-minute slot from the tutor's weekly availability.
/// Reads [DemoWizardProvider] only — never the service directly.
/// On desktop the slot chips lay out in a multi-column grid; on mobile
/// they wrap freely.
@RoutePage()
class SlotPage extends StatefulWidget {
  const SlotPage({super.key});

  @override
  State<SlotPage> createState() => _SlotPageState();
}

class _SlotPageState extends State<SlotPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DemoWizardProvider>().loadSlots();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    if (provider.loading && provider.slots.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null && provider.slots.isEmpty) {
      return EmptyState(
        message: 'Could not load slots: ${provider.error}',
      );
    }
    if (provider.slots.isEmpty) {
      return const EmptyState(
        message: 'No open slots this week — try another tutor.',
      );
    }
    final pad = context.pagePadding;
    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, 32),
      children: [
        const WizardEyebrow(text: 'Step 3 · Pick a time'),
        const SizedBox(height: 8),
        Text(
          '${provider.draft.tutorName}\'s open slots',
          style: TextStyle(
            fontSize: context.headingLarge,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
            letterSpacing: -0.02,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '30 minutes each, recorded.',
          style: TextStyle(
            fontSize: context.bodySize,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        WizardCard(
          padding: const EdgeInsets.all(10),
          child: context.isDesktop
              ? _DesktopSlotGrid(
                  slots: provider.slots,
                  selectedSlotId: provider.draft.slotId,
                  onSelect: (slot) {
                    provider.selectSlot(slot);
                    context.tabsRouter.setActiveIndex(3);
                  },
                )
              : Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final slot in provider.slots)
                      _SlotChip(
                        label: slot.label,
                        selected: slot.id == provider.draft.slotId,
                        onTap: () {
                          provider.selectSlot(slot);
                          context.tabsRouter.setActiveIndex(3);
                        },
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

/// Desktop grid: 4 columns of slot chips.
class _DesktopSlotGrid extends StatelessWidget {
  final List slots;
  final String? selectedSlotId;
  final ValueChanged<dynamic> onSelect;

  const _DesktopSlotGrid({
    required this.slots,
    required this.selectedSlotId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final slot in slots)
          SizedBox(
            width: 120,
            child: _SlotChip(
              label: slot.label,
              selected: slot.id == selectedSlotId,
              onTap: () => onSelect(slot),
            ),
          ),
      ],
    );
  }
}

class _SlotChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SlotChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.deepGreen : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.deepGreen : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.deepGreen.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.access_time_rounded,
              size: 18,
              color: selected ? Colors.white : AppColors.deepGreen,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
