import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/slot_grid.dart';

/// Step 3: pick a 30-minute slot from the tutor's weekly availability.
/// Reads [DemoWizardProvider] only — never the service directly.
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
    return Scaffold(
      appBar: AppBar(title: const Text('Pick a time')),
      body: Builder(
        builder: (context) {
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
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              SectionTitle(
                title: '${provider.draft.tutorName}’s open slots',
                subtitle: '30 minutes each, recorded.',
              ),
              const SizedBox(height: 16),
              SlotGrid(
                slots: provider.slots,
                selectedSlotId: null,
                onSelect: (slot) {
                  provider.selectSlot(slot);
                  context.router.push(const ConfirmDemoRoute());
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
