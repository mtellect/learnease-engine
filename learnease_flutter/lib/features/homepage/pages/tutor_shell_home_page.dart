import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';

class TutorShellHomePage extends StatelessWidget {
  const TutorShellHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(AppAssets.logo),
          ),
        ),
        title: const Text('Tutor Dashboard'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: _TutorHomePage(),
          ),
        ),
      ),
    );
  }
}

class _TutorHomePage extends StatelessWidget {
  const _TutorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome, Tutor', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Your upcoming demos and student progress will appear here.',
          style: context.textStyle14.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}
