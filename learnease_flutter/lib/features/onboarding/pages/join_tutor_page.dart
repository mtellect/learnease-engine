import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// Phase-0 stub for tutor onboarding (spec 5.1).
/// Sprint 1 replaces this with: profile builder > KYC gate >
/// bank capture > per-agent approval queue.
@RoutePage()
class JoinTutorPage extends StatelessWidget {
  const JoinTutorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Become a tutor')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Teach live from your browser and earn per session.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 12),
            Text(
              'ID verification happens before your first demo. '
              'The full signup flow lands here in Sprint 1.',
            ),
          ],
        ),
      ),
    );
  }
}
