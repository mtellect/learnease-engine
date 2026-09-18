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
class TutorAvailabilityPage extends StatelessWidget {
  const TutorAvailabilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorWizardProvider>();
    final app = provider.application;
    final canAdvance = app.canAdvanceKyc;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pagePadding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 3 OF 4'),
          const SizedBox(height: 8),
          Text('Availability', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Select the time slots you are available for demos.',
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
                    children: provider.slots.map((s) {
                      final selected =
                          app.availableSlots.contains(s.id);
                      return WizardChoiceChip(
                        label: s.label,
                        selected: selected,
                        onTap: () => provider.toggleSlot(s.id),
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
                    ? () => AutoTabsRouter.of(context).setActiveIndex(3)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
