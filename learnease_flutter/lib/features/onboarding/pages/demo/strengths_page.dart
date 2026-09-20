import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/section_title.dart';
import '../../providers/demo/demo_wizard_provider.dart';
import '../../widgets/strengths_card.dart';

/// Step 6: parent-visible post-demo outcome — sanitized strengths only
/// (Q9). Reads [DemoWizardProvider] only — never the service directly.
/// Full tutor notes are agent-only and are never fetched here.
@RoutePage()
class StrengthsPage extends StatefulWidget {
  final String bookingId;

  const StrengthsPage({super.key, required this.bookingId});

  @override
  State<StrengthsPage> createState() => _StrengthsPageState();
}

class _StrengthsPageState extends State<StrengthsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DemoWizardProvider>().loadResult(widget.bookingId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    final assessment = provider.assessment;
    return Scaffold(
      appBar: AppBar(title: const Text('Demo outcome')),
      body: Builder(
        builder: (context) {
          if (provider.loading && assessment == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if ((provider.error != null && assessment == null) ||
              assessment == null) {
            return EmptyState(
              message: 'Outcome not ready yet: ${provider.error}',
            );
          }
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
                label: 'Review offer',
                onPressed: () => context.router.push(
                  EnrollmentOfferRoute(offerId: 'offer-1'),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Discovery calls land in Sprint 1 (Step 2).',
                        ),
                      ),
                    );
                  },
                  child: const Text('Continue to discovery call'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
