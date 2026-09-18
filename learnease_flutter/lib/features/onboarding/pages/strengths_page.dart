import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../services/demo_service.dart';
import '../widgets/strengths_card.dart';

/// Step 6: parent-visible post-demo outcome — sanitized strengths only
/// (Q9). Full tutor notes stay agent-only and are never fetched here.
@RoutePage()
class StrengthsPage extends StatelessWidget {
  final String bookingId;

  const StrengthsPage({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo outcome')),
      body: FutureBuilder(
        future: demoService.result(bookingId),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return EmptyState(
              message: 'Outcome not ready yet: ${snapshot.error}',
            );
          }
          final assessment = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SectionTitle(
                title: 'How did it go?',
                subtitle: 'Strengths from the tutor, in plain words.',
              ),
              const SizedBox(height: 16),
              StrengthsCard(assessment: assessment),
              const SizedBox(height: 16),
              LearneaseButton(
                label: 'Continue to discovery call',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Discovery calls land in Sprint 1 (Step 2).',
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
