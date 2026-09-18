import 'package:flutter/material.dart';

import '../../../core/resources/app_text_styles.dart';

/// Eyebrow label — matches the landing page `.section-eyebrow` style:
/// uppercase, letter-spaced, small, deep green.
class WizardEyebrow extends StatelessWidget {
  final String text;

  const WizardEyebrow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(), style: AppTextStyles.eyebrow);
  }
}
