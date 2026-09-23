import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:learnease_flutter/features/curriculum/views/curriculum_view.dart';

@RoutePage()
class StudentCurriculumPage extends StatelessWidget {
  const StudentCurriculumPage({super.key});

  @override
  Widget build(BuildContext context) => const CurriculumView();
}
