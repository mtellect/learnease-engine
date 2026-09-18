import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/tutor_card.dart';

/// Step 2: ranked tutor shortlist with transparent score reasons (5.2).
/// Reads [DemoWizardProvider] only — never the service directly.
/// Sprint 1 adds explicit "request a specific tutor" + auto-match toggle;
/// the placeholder queue already ranks, so the UI just renders it.
@RoutePage()
class TutorPickPage extends StatefulWidget {
  const TutorPickPage({super.key});

  @override
  State<TutorPickPage> createState() => _TutorPickPageState();
}

class _TutorPickPageState extends State<TutorPickPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DemoWizardProvider>().loadTutors();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Choose your tutor')),
      body: Builder(
        builder: (context) {
          if (provider.loading && provider.tutors.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null && provider.tutors.isEmpty) {
            return EmptyState(
              message: 'Could not load tutors: ${provider.error}',
            );
          }
          if (provider.tutors.isEmpty) {
            return const EmptyState(
              message: 'No tutors available right now — try another subject.',
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              SectionTitle(
                title: 'Tutors for ${provider.draft.wardName}',
                subtitle: 'Ranked openly — every reason shown, no black box.',
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < provider.tutors.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TutorCard(
                    tutor: provider.tutors[i],
                    rank: i + 1,
                    selected: false,
                    onSelect: () {
                      final tutor = provider.tutors[i];
                      provider.selectTutor(tutor);
                      context.router.push(const SlotRoute());
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
