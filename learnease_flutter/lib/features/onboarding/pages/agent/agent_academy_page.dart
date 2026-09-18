import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/agent/agent_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';
import '../../../../core/widgets/learnease_text_field.dart';

@RoutePage()
class AgentAcademyPage extends StatefulWidget {
  const AgentAcademyPage({super.key});

  @override
  State<AgentAcademyPage> createState() => _AgentAcademyPageState();
}

class _AgentAcademyPageState extends State<AgentAcademyPage> {
  final _nameCtl = TextEditingController();
  final _descCtl = TextEditingController();
  final _nameFocus = FocusNode();
  final _descFocus = FocusNode();

  @override
  void dispose() {
    _nameCtl.dispose();
    _descCtl.dispose();
    _nameFocus.dispose();
    _descFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentWizardProvider>();
    final canAdvance = provider.application.canAdvanceContact;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.pagePadding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WizardEyebrow(text: 'STEP 1 OF 4'),
          const SizedBox(height: 8),
          Text('Your Academy', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Tell us about your tutoring academy.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          WizardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LearneaseTextField(
                  label: 'Academy name',
                  controller: _nameCtl,
                  focusNode: _nameFocus,
                  onChanged: (v) => provider.updateAcademy(academyName: v),
                ),
                const SizedBox(height: 16),
                LearneaseTextField(
                  label: 'Description (optional)',
                  controller: _descCtl,
                  focusNode: _descFocus,
                  maxLines: 3,
                  onChanged: (v) => provider.updateAcademy(description: v),
                ),
              ],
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
                    ? () => AutoTabsRouter.of(context).setActiveIndex(1)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
