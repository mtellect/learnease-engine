import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../views/curriculum_view.dart';

/// Flat curriculum route (cross-shell). Renders the shared [CurriculumView];
/// role shells can also embed [CurriculumView] directly in their nav tabs.
@RoutePage()
class CurriculumPage extends StatelessWidget {
  const CurriculumPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: CurriculumView());
}
