import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/cta_button.dart';
import '../../providers/tutor/tutor_wizard_provider.dart';
import '../../widgets/wizard_card.dart';
import '../../widgets/wizard_eyebrow.dart';

@RoutePage()
class TutorProfilePage extends StatefulWidget {
  const TutorProfilePage({super.key});

  @override
  State<TutorProfilePage> createState() => _TutorProfilePageState();
}

class _TutorProfilePageState extends State<TutorProfilePage> {
  final _nameCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _emailCtl = TextEditingController();

  @override
  void dispose() {
    _nameCtl.dispose();
    _phoneCtl.dispose();
    _emailCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TutorWizardProvider>();
    final app = provider.application;
    final canAdvance = app.canAdvanceSubjects;

    if (_nameCtl.text.isEmpty && app.fullName != null) {
      _nameCtl.text = app.fullName!;
    }
    if (_phoneCtl.text.isEmpty && app.phone != null) {
      _phoneCtl.text = app.phone!;
    }
    if (_emailCtl.text.isEmpty && app.email != null) {
      _emailCtl.text = app.email!;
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
          Text('Your Profile', style: context.headingLarge),
          const SizedBox(height: 8),
          Text(
            'Tell us about yourself. This information helps us verify your identity.',
            style: context.textStyle14.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          WizardCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildField(
                  label: 'Full name',
                  controller: _nameCtl,
                  onChanged: (v) => provider.updateProfile(fullName: v),
                ),
                const SizedBox(height: 16),
                _buildField(
                  label: 'Phone number',
                  controller: _phoneCtl,
                  keyboardType: TextInputType.phone,
                  onChanged: (v) => provider.updateProfile(phone: v),
                ),
                const SizedBox(height: 16),
                _buildField(
                  label: 'Email address',
                  controller: _emailCtl,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (v) => provider.updateProfile(email: v),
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
