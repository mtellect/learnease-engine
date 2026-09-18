import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../providers/demo_wizard_provider.dart';
import '../widgets/wizard_avatar.dart';
import '../widgets/wizard_card.dart';
import '../widgets/wizard_eyebrow.dart';

/// Step 2: ranked tutor shortlist with transparent score reasons (5.2).
/// Reads [DemoWizardProvider] only — never the service directly.
/// On desktop the tutor cards sit in a 2-column grid; on mobile they
/// stack vertically.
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
    final pad = context.pagePadding;
    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, 32),
      children: [
        const WizardEyebrow(text: 'Step 2 · Choose a tutor'),
        const SizedBox(height: 8),
        Text(
          'Tutors for ${provider.draft.wardName}',
          style: TextStyle(
            fontSize: context.headingLarge,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
            letterSpacing: -0.02,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Ranked openly — every reason shown, no black box.',
          style: TextStyle(
            fontSize: context.bodySize,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        if (context.isDesktop)
          _DesktopTutorGrid(
            tutors: provider.tutors,
            onSelect: (tutor) {
              provider.selectTutor(tutor);
              context.tabsRouter.setActiveIndex(2);
            },
          )
        else
          for (var i = 0; i < provider.tutors.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _TutorTile(
                name: provider.tutors[i].name,
                rating: provider.tutors[i].rating,
                reasons: provider.tutors[i].reasons
                    .map((r) => r.text)
                    .toList(),
                rank: i + 1,
                onSelect: () {
                  provider.selectTutor(provider.tutors[i]);
                  context.tabsRouter.setActiveIndex(2);
                },
              ),
            ),
      ],
    );
  }
}

/// Desktop 2-column grid for tutor tiles.
class _DesktopTutorGrid extends StatelessWidget {
  final List tutors;
  final void Function(dynamic tutor) onSelect;

  const _DesktopTutorGrid({required this.tutors, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (var i = 0; i < tutors.length; i++)
          SizedBox(
            width: (context.maxContentWidth - context.pagePadding * 2 - 12) / 2,
            child: _TutorTile(
              name: tutors[i].name,
              rating: tutors[i].rating,
              reasons: tutors[i].reasons.map((r) => r.text).toList(),
              rank: i + 1,
              onSelect: () => onSelect(tutors[i]),
            ),
          ),
      ],
    );
  }
}

class _TutorTile extends StatelessWidget {
  final String name;
  final double rating;
  final List<String> reasons;
  final int rank;
  final VoidCallback onSelect;

  const _TutorTile({
    required this.name,
    required this.rating,
    required this.reasons,
    required this.rank,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return WizardCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              WizardAvatar(letter: name[0], size: 44),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.goldSoft,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                                color: AppColors.gold.withValues(alpha: 0.4)),
                          ),
                          child: Text(
                            '#$rank',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppColors.goldInk,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 16, color: AppColors.gold),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onSelect,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF18603F), Color(0xFF0A2F21)],
                    ),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepGreen.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Text(
                    'Choose',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (reasons.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final reason in reasons)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle_rounded,
                              size: 14, color: AppColors.deepGreen),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              reason,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.brandDeep,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
