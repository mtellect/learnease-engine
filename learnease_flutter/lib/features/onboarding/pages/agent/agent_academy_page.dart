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

@RoutePage()
class AgentAcademyPage extends StatefulWidget {
  const AgentAcademyPage({super.key});

  @override
  State<AgentAcademyPage> createState() => _AgentAcademyPageState();
}

class _AgentAcademyPageState extends State<AgentAcademyPage> {
  final _nameCtl = TextEditingController();
  final _descCtl = TextEditingController();

  @override
  void dispose() {
    _nameCtl.dispose();
    _descCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AgentWizardProvider>();
    final app = provider.application;
    final canAdvance = app.canAdvanceContact;

    if (_nameCtl.text.isEmpty && app.academyName != null) {
      _nameCtl.text = app.academyName!;
    }
    if (_descCtl.text.isEmpty && app.description != null) {
      _descCtl.text = app.description!;
    }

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
                _buildField(
                  label: 'Academy name',
                  controller: _nameCtl,
                  onChanged: (v) => provider.updateAcademy(academyName: v),
                ),
                const SizedBox(height: 16),
                _buildField(
                  label: 'Description (optional)',
                  controller: _descCtl,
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

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label14Bold),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            hintStyle: AppTextStyles.body14.copyWith(color: AppColors.muted),
            filled: true,
            fillColor: AppColors.surfaceSoft,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}
