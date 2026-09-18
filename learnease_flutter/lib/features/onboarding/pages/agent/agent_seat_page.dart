import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/agent/agent_wizard_provider.dart';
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
          Expanded(
            child: loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.deepGreen,
                    ),
                  )
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    itemCount: provider.tiers.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final tier = provider.tiers[index];
                      final selected = app.seatTier == tier.id;
                      final recommended = tier.id == 'growth';
                      return SizedBox(
                        width: context.isMobile ? 270 : 290,
                        child: _TierCard(
                          tier: tier,
                          selected: selected,
                          recommended: recommended,
                          onTap: () => provider.selectTier(tier.id),
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: EdgeInsets.only(bottom: context.pagePadding),
            child: SizedBox(
              width: double.infinity,
              child: LearneaseButton(
                label: canSubmit
                    ? 'Continue with ${provider.tiers.firstWhere((t) => t.id == app.seatTier).name}'
                    : 'Select a plan to continue',
                onPressed: canSubmit && !loading
                    ? () => provider.submit(
                        onSuccess: () => context.router.push(
                          const AgentWizardSubmittedRoute(),
                        ),
                        onError: (error) {
                          // Error is set in provider state, UI will rebuild
                        },
                      )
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
  final bool recommended;
  final VoidCallback onTap;

  const _TierCard({
    required this.tier,
    required this.selected,
    required this.recommended,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? AppColors.deepGreen
                : recommended
                ? AppColors.gold
                : AppColors.line,
            width: selected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? AppColors.deepGreen.withValues(alpha: 0.12)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: selected ? 16 : 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              decoration: BoxDecoration(
                color: recommended ? AppColors.goldSoft : AppColors.surfaceSoft,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (recommended)
                        Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.gold,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'POPULAR',
                            style: AppTextStyles.label11Bold.copyWith(
                              color: AppColors.brandDeep,
                            ),
                          ),
                        ),
                      Text(
                        tier.name,
                        style: AppTextStyles.label14Bold.copyWith(
                          fontSize: 16,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (tier.price == 0)
                        Text(
                          'Free',
                          style: AppTextStyles.h1Desktop.copyWith(
                            fontSize: 32,
                          ),
                        )
                      else ...[
                        Text(
                          '\$${tier.price}',
                          style: AppTextStyles.h1Desktop.copyWith(
                            fontSize: 32,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4, left: 4),
                          child: Text(
                            '/mo',
                            style: AppTextStyles.body14.copyWith(
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            // Features
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final feature in tier.features) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 16,
                            color: AppColors.deepGreen,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              feature,
                              style: AppTextStyles.body14.copyWith(
                                color: AppColors.inkSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
            // Select button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onTap,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: selected
                        ? AppColors.deepGreen
                        : Colors.white,
                    foregroundColor: selected
                        ? Colors.white
                        : AppColors.deepGreen,
                    side: BorderSide(
                      color: selected
                          ? AppColors.deepGreen
                          : AppColors.deepGreen.withValues(alpha: 0.3),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    selected ? 'Selected' : 'Select',
                    style: AppTextStyles.label14Bold.copyWith(
                      color: selected ? Colors.white : AppColors.deepGreen,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
