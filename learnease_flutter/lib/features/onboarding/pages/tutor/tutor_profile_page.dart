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
import '../../../../core/widgets/learnease_text_field.dart';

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
  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _emailFocus = FocusNode();

  @override
  void dispose() {
    _nameCtl.dispose();
    _phoneCtl.dispose();
    _emailCtl.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorWizardProvider>();
    final canAdvance = provider.application.canAdvanceSubjects;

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
                LearneaseTextField(
                  label: 'Full name',
                  controller: _nameCtl,
                  focusNode: _nameFocus,
                  onChanged: (v) => provider.updateProfile(fullName: v),
                ),
                const SizedBox(height: 16),
                LearneaseTextField(
                  label: 'Phone number',
                  controller: _phoneCtl,
                  focusNode: _phoneFocus,
                  keyboardType: TextInputType.phone,
                  onChanged: (v) => provider.updateProfile(phone: v),
                ),
                const SizedBox(height: 16),
                LearneaseTextField(
                  label: 'Email address',
                  controller: _emailCtl,
                  focusNode: _emailFocus,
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
}
