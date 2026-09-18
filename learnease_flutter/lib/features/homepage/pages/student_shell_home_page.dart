import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';

class StudentShellHomePage extends StatelessWidget {
  const StudentShellHomePage({super.key});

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
        title: const Text('Learnease'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: _StudentHomePage(),
          ),
        ),
      ),
    );
  }
}

class _StudentHomePage extends StatelessWidget {
  const _StudentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome to Learnease', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Book a free demo, browse subjects, or view your upcoming classes.',
          style: context.textStyle14.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}
