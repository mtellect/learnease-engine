import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// Phase-0 stub for agent onboarding (spec 2.2).
/// Sprint 1 replaces this with: application > ID+phone gate >
/// approval > seat tier + workspace provisioning.
@RoutePage()
class JoinAgentPage extends StatelessWidget {
  const JoinAgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Run your academy')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Rent seats for your teaching business on Learnease.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 12),
            Text(
              'Manage tutors, cycles, payments and payouts from one console. '
              'The full application flow lands here in Sprint 1.',
            ),
          ],
        ),
      ),
    );
  }
}