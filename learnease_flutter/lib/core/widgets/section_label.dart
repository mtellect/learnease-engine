import 'package:flutter/material.dart';

import '../resources/app_text_styles.dart';

/// Small uppercase section label in the landing eyebrow language.
///
/// Used to split a page into groups (e.g. "Live now" / "Upcoming").
class SectionLabel extends StatelessWidget {
  final String label;

  const SectionLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(label.toUpperCase(), style: AppTextStyles.eyebrow);
  }
}
