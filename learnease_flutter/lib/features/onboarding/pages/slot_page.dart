import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../models/demo_draft.dart';
import '../services/demo_service.dart';
import '../widgets/slot_grid.dart';

/// Step 3: pick a 30-minute slot from the tutor's weekly availability.
@RoutePage()
class SlotPage extends StatelessWidget {
  final DemoDraft draft;

  const SlotPage({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    assert(draft.canPickSlot, 'SlotPage needs a tutor in draft');
    return Scaffold(
      appBar: AppBar(title: const Text('Pick a time')),
      body: FutureBuilder(
        future: demoService.slots(draft.tutorId!),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return EmptyState(
              message: 'Could not load slots: ${snapshot.error}',
            );
          }
          final slots = snapshot.data!;
          if (slots.isEmpty) {
            return const EmptyState(
              message: 'No open slots this week — try another tutor.',
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              SectionTitle(
                title: '${draft.tutorName}’s open slots',
                subtitle: '30 minutes each, recorded.',
              ),
              const SizedBox(height: 16),
              SlotGrid(
                slots: slots,
                selectedSlotId: null,
                onSelect: (slot) => context.router.push(
                  ConfirmDemoRoute(
                    draft: draft.copyWith(
                      slotId: slot.id,
                      slotLabel: slot.label,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
