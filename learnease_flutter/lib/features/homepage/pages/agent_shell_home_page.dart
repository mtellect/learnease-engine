import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';

class AgentShellHomePage extends StatelessWidget {
  const AgentShellHomePage({super.key});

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
        title: const Text('Agent Dashboard'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.maxContentWidth),
          child: Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: _AgentHomePage(),
          ),
        ),
      ),
    );
  }
}

class _AgentHomePage extends StatelessWidget {
  const _AgentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome, Agent', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Manage your tutors, students, and academy from here.',
          style: context.textStyle14.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}
