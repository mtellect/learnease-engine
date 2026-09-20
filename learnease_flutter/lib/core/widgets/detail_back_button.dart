import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

/// Left-aligned back button for detail views rendered inside a shell.
///
/// Falls back to popping the ambient router; shells pass an [onBack] that
/// returns to their list so the home nav stays put.
class DetailBackButton extends StatelessWidget {
  final VoidCallback? onBack;

  const DetailBackButton({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        onPressed: onBack ?? () => context.router.maybePop(),
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Back',
      ),
    );
  }
}
