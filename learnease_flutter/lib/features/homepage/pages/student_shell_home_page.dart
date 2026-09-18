import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';

class StudentShellHomePage extends StatelessWidget {
  final Widget child;

  const StudentShellHomePage({super.key, required this.child});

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
            child: child,
          ),
        ),
      ),
    );
  }
}
