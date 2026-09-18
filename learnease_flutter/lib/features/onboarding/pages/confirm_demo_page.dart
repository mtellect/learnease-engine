import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/section_title.dart';
import '../models/demo_draft.dart';
import '../services/demo_service.dart';

/// Step 4: review the demo summary, then confirm the booking.
@RoutePage()
class ConfirmDemoPage extends StatefulWidget {
  final DemoDraft draft;

  const ConfirmDemoPage({super.key, required this.draft});

  @override
  State<ConfirmDemoPage> createState() => _ConfirmDemoPageState();
}

class _ConfirmDemoPageState extends State<ConfirmDemoPage> {
  bool _booking = false;
  String? _error;

  Future<void> _confirm() async {
    final draft = widget.draft;
    assert(draft.canConfirm, 'ConfirmDemoPage needs a complete draft');
    setState(() {
      _booking = true;
      _error = null;
    });
    try {
      final booking = await demoService.book(
        wardId: draft.wardId!,
        subjectCode: draft.subjectCode!,
        tutorId: draft.tutorId!,
        slotId: draft.slotId!,
      );
      if (!mounted) return;
      context.router.push(BookedRoute(booking: booking));
    } catch (e) {
      setState(() {
        _booking = false;
        _error = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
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
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
          const SizedBox(height: 16),
          _booking
              ? const Center(child: CircularProgressIndicator())
              : LearneaseButton(label: 'Confirm free demo', onPressed: _confirm),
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
