import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/subject_card.dart';

/// Step 1 of the demo journey: pick a child, then a subject.
///
/// State lives in [DemoWizardProvider] (provider + get_it pattern example).
/// Enforces the per-subject cap (Q6: max 3/child) inline — capped subjects
/// disable with a message instead of failing at confirm time.
@RoutePage()
class ChildSubjectPage extends StatefulWidget {
  const ChildSubjectPage({super.key});

  @override
  State<ChildSubjectPage> createState() => _ChildSubjectPageState();
}

class _ChildSubjectPageState extends State<ChildSubjectPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DemoWizardProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DemoWizardProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Book a free demo')),
      body: Builder(
        builder: (context) {
          if (provider.loading && provider.wards.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.error != null && provider.wards.isEmpty) {
            return EmptyState(
              message: 'Could not load demo options: ${provider.error}',
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SectionTitle(
                title: 'Who is the demo for?',
                subtitle: 'One free 30-minute demo per subject, up to 3 per child.',
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  for (final ward in provider.wards)
                    ChoiceChip(
                      label: Text(ward.name),
                      selected: ward.id == provider.draft.wardId,
                      onSelected: (_) => provider.selectWard(ward),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              const SectionTitle(title: 'Pick a subject'),
              const SizedBox(height: 12),
              for (final subject in provider.subjects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SubjectCard(
                    subject: subject,
                    selected: subject.code == provider.draft.subjectCode,
                    onSelect: () => provider.selectSubject(subject),
                  ),
                ),
              const SizedBox(height: 16),
              LearneaseButton(
                label: 'Continue',
                onPressed: provider.draft.canPickTutor
                    ? () => context.router.push(
                          const TutorPickRoute(),
                        )
                    : null,
              ),
            ],
          );
        },
      ),
    );
  }
}
