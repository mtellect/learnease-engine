import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/agent/agent_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';

@RoutePage()
class AgentSeatPage extends StatelessWidget {
  const AgentSeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentWizardProvider>();
    final app = provider.application;
    final loading = provider.loading;
    final canSubmit = app.isComplete;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pagePadding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 4 OF 4'),
          const SizedBox(height: 8),
          Text('Choose Your Plan', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Select a seat tier for your academy.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          WizardCard(
            child: loading
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(
                        color: AppColors.deepGreen,
                      ),
                    ),
                  )
                : Column(
                    children: provider.tiers.map((tier) {
                      final selected = app.seatTier == tier.id;
                      return _TierCard(
                        tier: tier,
                        selected: selected,
                        onTap: () => provider.selectTier(tier.id),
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
                label: 'Submit Application',
                onPressed: canSubmit && !loading
                    ? () async {
                        await provider.submit();
                        if (context.mounted) {
                          context.router.push(
                            const AgentWizardSubmittedRoute(),
                          );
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

class _TierCard extends StatelessWidget {
  final dynamic tier;
  final bool selected;
  final VoidCallback onTap;

  const _TierCard({
    required this.tier,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppColors.mint : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.deepGreen : AppColors.line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.deepGreen : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.deepGreen : AppColors.muted,
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tier.name,
                    style: AppTextStyles.label14Bold.copyWith(
                      color: selected ? AppColors.deepGreen : AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tier.price == 0
                        ? 'Free forever'
                        : '\$${tier.price}/month',
                    style: AppTextStyles.body14.copyWith(
                      color: AppColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${tier.maxStudents == -1 ? '∞' : tier.maxStudents} students',
                  style: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                ),
                Text(
                  '${tier.maxTutors == -1 ? '∞' : tier.maxTutors} tutors',
                  style: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
