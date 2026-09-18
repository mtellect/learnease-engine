import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/navigation/app_router.gr.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_title.dart';
import '../models/demo_draft.dart';
import '../services/demo_service.dart';
import '../widgets/tutor_card.dart';

/// Step 2: ranked tutor shortlist with transparent score reasons (5.2).
/// Sprint 1 adds explicit "request a specific tutor" + auto-match toggle;
/// the placeholder queue already ranks, so the UI just renders it.
@RoutePage()
class TutorPickPage extends StatelessWidget {
  final DemoDraft draft;

  const TutorPickPage({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    assert(draft.canPickTutor, 'TutorPickPage needs ward + subject in draft');
    return Scaffold(
      appBar: AppBar(title: const Text('Choose your tutor')),
      body: FutureBuilder(
        future: demoService.tutors(draft.subjectCode!),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return EmptyState(
              message: 'Could not load tutors: ${snapshot.error}',
            );
          }
          final tutors = snapshot.data!;
          if (tutors.isEmpty) {
            return const EmptyState(
              message: 'No tutors available right now — try another subject.',
            );
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              SectionTitle(
                title: 'Tutors for ${draft.wardName}',
                subtitle: 'Ranked openly — every reason shown, no black box.',
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < tutors.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TutorCard(
                    tutor: tutors[i],
                    rank: i + 1,
                    selected: false,
                    onSelect: () => context.router.push(
                      SlotRoute(
                        draft: draft.copyWith(
                          tutorId: tutors[i].id,
                          tutorName: tutors[i].name,
                        ),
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
