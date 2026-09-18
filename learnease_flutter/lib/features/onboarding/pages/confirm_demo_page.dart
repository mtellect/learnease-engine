import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/section_title.dart';
import '../providers/demo_wizard_provider.dart';

/// Step 4: review the demo summary, then confirm the booking.
/// Reads [DemoWizardProvider] only — never the service directly.
@RoutePage()
class ConfirmDemoPage extends StatelessWidget {
  const ConfirmDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    final draft = provider.draft;
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm demo')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SectionTitle(
            title: 'One last check',
            subtitle: 'Free — nothing is charged for demos.',
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _row('Child', draft.wardName ?? '—'),
                  _row('Subject', draft.subjectName ?? draft.subjectCode ?? '—'),
                  _row('Tutor', draft.tutorName ?? '—'),
                  _row('When', draft.slotLabel ?? '—'),
                  _row('Length', '30 minutes, recorded'),
                ],
              ),
            ),
          ),
          if (provider.error != null) ...[
            const SizedBox(height: 12),
            Text(
              provider.error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 16),
          provider.loading
              ? const Center(child: CircularProgressIndicator())
              : LearneaseButton(
                  label: 'Confirm free demo',
                  onPressed: () async {
                    await provider.confirmBooking();
                    if (!context.mounted) return;
                    final booking = provider.booking;
                    if (booking != null) {
                      context.router.push(BookedRoute(booking: booking));
                    }
                  },
                ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}
