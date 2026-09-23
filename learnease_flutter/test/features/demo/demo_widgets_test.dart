import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/core/resources/theme.dart';
import 'package:learnease_flutter/features/onboarding/widgets/strengths_card.dart';
import 'package:learnease_flutter/features/onboarding/widgets/subject_card.dart';
import 'package:learnease_flutter/features/onboarding/widgets/tutor_card.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: buildTheme(Brightness.light),
    home: Scaffold(body: child),
  );
}

void main() {
  group('SubjectCard', () {
    testWidgets('shows remaining demos and selects', (tester) async {
      var selected = false;
      await tester.pumpWidget(
        _wrap(
          SubjectCard(
            subject: DemoSubject(
              code: 'maths',
              name: 'Mathematics',
              demosUsed: 1,
              demosMax: 3,
            ),
            selected: false,
            onSelect: () => selected = true,
          ),
        ),
      );
      expect(find.text('2 of 3 free demos left'), findsOneWidget);
      await tester.tap(find.byType(ListTile));
      expect(selected, isTrue);
    });

    testWidgets('disables at cap with message (Q6)', (tester) async {
      await tester.pumpWidget(
        _wrap(
          SubjectCard(
            subject: DemoSubject(
              code: 'science',
              name: 'Science',
              demosUsed: 3,
              demosMax: 3,
            ),
            selected: false,
            onSelect: () {},
          ),
        ),
      );
      expect(
        find.text('Demo limit reached — pick another subject'),
        findsOneWidget,
      );
    });
  });

  group('TutorCard', () {
    testWidgets('renders rank, rating and every reason', (tester) async {
      await tester.pumpWidget(
        _wrap(
          TutorCard(
            tutor: DemoTutor(
              id: 'tutor-jane',
              name: 'Jane',
              subjectCodes: ['maths'],
              rating: 4.8,
              reasons: [DemoTutorReason(text: 'Teaches Mathematics')],
            ),
            rank: 1,
            selected: false,
            onSelect: () {},
          ),
        ),
      );
      expect(find.text('#1 Jane'), findsOneWidget);
      expect(find.text('4.8'), findsOneWidget);
      expect(find.text('Teaches Mathematics'), findsOneWidget);
    });
  });

  group('StrengthsCard (Q9)', () {
    testWidgets('renders strengths and headline only', (tester) async {
      final booking = DemoBooking(
        id: 'demo-1',
        ward: DemoWard(id: 'ward-1', name: 'Kid 1'),
        subject: DemoSubject(
          code: 'maths',
          name: 'Mathematics',
          demosUsed: 0,
          demosMax: 3,
        ),
        tutor: DemoTutor(
          id: 'tutor-jane',
          name: 'Jane',
          subjectCodes: ['maths'],
          rating: 4.8,
          reasons: [],
        ),
        slot: DemoSlot(
          id: 'slot-1',
          tutorId: 'tutor-jane',
          start: DateTime.utc(2026, 9, 23, 15),
          end: DateTime.utc(2026, 9, 23, 15, 30),
          label: 'Tue 4:00 PM',
        ),
        owningAgentId: 'house',
      );
      await tester.pumpWidget(
        _wrap(
          StrengthsCard(
            assessment: DemoAssessmentView(
              booking: booking,
              strengths: const ['Strong number sense'],
              headline: 'Ready for Fractions 2',
            ),
          ),
        ),
      );
      expect(find.text('Ready for Fractions 2'), findsOneWidget);
      expect(find.text('Strong number sense'), findsOneWidget);
    });
  });
}
