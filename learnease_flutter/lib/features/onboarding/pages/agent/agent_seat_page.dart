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
                        width: context.isMobile ? 260 : 300,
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
          color: selected ? AppColors.mint : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? AppColors.deepGreen
                : recommended
                ? AppColors.gold
                : AppColors.line,
            width: selected
                ? 2
                : recommended
                ? 1.5
                : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.deepGreen.withValues(alpha: 0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected
                              ? AppColors.deepGreen
                              : Colors.transparent,
                          border: Border.all(
                            color: selected
                                ? AppColors.deepGreen
                                : AppColors.muted,
                            width: 2,
                          ),
                        ),
                        child: selected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 12,
                              )
                            : null,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        tier.name,
                        style: AppTextStyles.label14Bold.copyWith(
                          color: selected ? AppColors.deepGreen : AppColors.ink,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tier.price == 0 ? 'Free forever' : '\$${tier.price}/month',
                    style: AppTextStyles.h1Desktop.copyWith(
                      color: selected ? AppColors.deepGreen : AppColors.ink,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      _LimitChip(
                        icon: Icons.people_outline,
                        label: tier.maxStudents == -1
                            ? '∞ students'
                            : '${tier.maxStudents} students',
                      ),
                      const SizedBox(width: 12),
                      _LimitChip(
                        icon: Icons.school_outlined,
                        label: tier.maxTutors == -1
                            ? '∞ tutors'
                            : '${tier.maxTutors} tutors',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (recommended)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'RECOMMENDED',
                    style: AppTextStyles.label11Bold.copyWith(
                      color: AppColors.goldInk,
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

class _LimitChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _LimitChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.muted),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTextStyles.body14.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
