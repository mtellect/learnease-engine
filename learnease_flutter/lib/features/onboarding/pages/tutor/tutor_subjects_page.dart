import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/tutor/tutor_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_choice_chip.dart';
import '../../widgets/wizard_eyebrow.dart';

@RoutePage()
class TutorSubjectsPage extends StatefulWidget {
  const TutorSubjectsPage({super.key});

  @override
  State<TutorSubjectsPage> createState() => _TutorSubjectsPageState();
}

class _TutorSubjectsPageState extends State<TutorSubjectsPage> {
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      context.read<TutorWizardProvider>().loadSubjects();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorWizardProvider>();
    final app = provider.application;
    final canAdvance = app.canAdvanceAvailability;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pagePadding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 2 OF 4'),
          const SizedBox(height: 8),
          Text('Teaching Subjects', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Which subjects can you tutor? Select at least one.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          WizardCard(
            child: provider.loading
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(
                        color: AppColors.deepGreen,
                      ),
                    ),
                  )
                : Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: provider.subjects.map((s) {
                      final selected = app.subjectCodes.contains(s.code);
                      return WizardChoiceChip(
                        label: s.name,
                        selected: selected,
                        onTap: () => provider.toggleSubject(s.code),
                      );
                    }).toList(),
                  ),
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: context.pagePadding),
            child: SizedBox(
              width: double.infinity,
              child: LearneaseButton(
                label: 'Next',
                onPressed: canAdvance
                    ? () async {
                        await provider.loadSlots();
                        if (context.mounted) {
                          AutoTabsRouter.of(context).setActiveIndex(2);
                        }
                      }
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
