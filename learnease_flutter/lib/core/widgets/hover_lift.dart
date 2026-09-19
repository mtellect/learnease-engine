import 'package:flutter/material.dart';

import '../resources/app_shadows.dart';

/// Desktop hover lift for cards: subtle rise + soft brand shadow.
///
/// Mouse-only (no-ops on touch) and cheap — wraps existing cards without
/// touching their internals.
class HoverLift extends StatefulWidget {
  final Widget child;

  const HoverLift({super.key, required this.child});

  @override
  State<HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.basic,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: _hovered ? AppShadows.shadowSm : null,
        ),
        child: widget.child,
      ),
    );
  }
}
