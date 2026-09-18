import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/cta_button.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../models/demo_draft.dart';
import '../services/demo_service.dart';
import '../widgets/subject_card.dart';

/// Step 1 of the demo journey: pick a child, then a subject.
///
/// Enforces the per-subject cap (Q6: max 3/child) inline — capped subjects
/// disable with a message instead of failing at confirm time.
@RoutePage()
class ChildSubjectPage extends StatefulWidget {
  const ChildSubjectPage({super.key});

  @override
  State<ChildSubjectPage> createState() => _ChildSubjectPageState();
}

class _ChildSubjectPageState extends State<ChildSubjectPage> {
  DemoDraft _draft = const DemoDraft();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a free demo')),
      body: FutureBuilder(
        future: Future.wait([
          demoService.wards(),
          demoService.subjects(),
        ]),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return EmptyState(
              message: 'Could not load demo options: ${snapshot.error}',
            );
          }
          final wards = (snapshot.data![0] as List).cast<DemoWard>();
          final subjects = (snapshot.data![1] as List).cast<DemoSubject>();
          if (_draft.wardId == null && wards.isNotEmpty) {
            _draft = _draft.copyWith(
              wardId: wards.first.id,
              wardName: wards.first.name,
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
                  for (final ward in wards)
                    ChoiceChip(
                      label: Text(ward.name),
                      selected: ward.id == _draft.wardId,
                      onSelected: (_) => setState(() {
                        _draft = _draft.copyWith(
                          wardId: ward.id,
                          wardName: ward.name,
                        );
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              const SectionTitle(title: 'Pick a subject'),
              const SizedBox(height: 12),
              for (final subject in subjects)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SubjectCard(
                    subject: subject,
                    selected: subject.code == _draft.subjectCode,
                    onSelect: () => setState(() {
                      _draft = _draft.copyWith(
                        subjectCode: subject.code,
                        subjectName: subject.name,
                      );
                    }),
                  ),
                ),
              const SizedBox(height: 16),
              LearneaseButton(
                label: 'Continue',
                onPressed: _draft.canPickTutor
                    ? () => context.router.push(
                          TutorPickRoute(draft: _draft),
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
