import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/assessment/providers/session_take_home_provider.dart';
import 'package:learnease_flutter/features/assessment/services/i_assessment_service.dart';
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_take_home_page.dart';
import 'package:learnease_flutter/features/whiteboard/providers/whiteboard_provider.dart';
import 'package:learnease_flutter/features/whiteboard/services/mock_room_adapter.dart';
import 'package:provider/provider.dart';

/// In-memory take-homes for a session, incl. assign (POC ch.8.1).
class _FakeAssessmentService implements IAssessmentService {
  _FakeAssessmentService(List<TakeHome> seed) : takeHomes = [...seed];

  final List<TakeHome> takeHomes;
  int assigns = 0;

  @override
  Future<List<TakeHome>> listSessionTakeHomes(String sessionId) async =>
      List<TakeHome>.unmodifiable(takeHomes);

  @override
  Future<TakeHome> assignTakeHome({
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required TakeHomeType type,
  }) async {
    assigns++;
    final takeHome = TakeHome(
      id: 'th-new-$assigns',
      sessionId: sessionId,
      subject: subject,
      title: title,
      description: description,
      dueDate: dueDate,
      type: type,
      status: TakeHomeStatus.pending,
    );
    takeHomes.add(takeHome);
    return takeHome;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

TakeHome _takeHome(String id, String title) => TakeHome(
  id: id,
  sessionId: 's1',
  subject: 'Mathematics',
  title: title,
  description: 'Practice set.',
  dueDate: DateTime.now().add(const Duration(days: 1)),
  type: TakeHomeType.objective,
  status: TakeHomeStatus.pending,
);

Widget _wrap(SessionTakeHomeProvider provider) => MultiProvider(
  providers: [
    ChangeNotifierProvider<WhiteboardProvider>(
      create: (_) => WhiteboardProvider(
        adapter: MockRoomAdapter(),
        isTutor: true,
      ),
    ),
    ChangeNotifierProvider<SessionTakeHomeProvider>.value(value: provider),
  ],
  child: const MaterialApp(home: Scaffold(body: WhiteboardTakeHomePage())),
);

SessionTakeHomeProvider _provider(_FakeAssessmentService service) =>
    SessionTakeHomeProvider(service, sessionId: 's1');

void main() {
  testWidgets('take-home tab lists session work', (tester) async {
    final provider = _provider(
      _FakeAssessmentService([_takeHome('th1', 'Fractions practice')]),
    )..load();

    await tester.pumpWidget(_wrap(provider));
    await tester.pump();
    await tester.pump();

    expect(find.text('Fractions practice'), findsOneWidget);
    provider.dispose();
  });

  testWidgets('take-home empty state shows', (tester) async {
    final provider = _provider(_FakeAssessmentService([]))..load();

    await tester.pumpWidget(_wrap(provider));
    await tester.pump();
    await tester.pump();

    expect(find.text('No take-home work yet'), findsOneWidget);
    expect(find.text('Assign take-home work'), findsOneWidget);
    provider.dispose();
  });

  testWidgets('take-home assign adds to the list and closes the form', (
    tester,
  ) async {
    final service = _FakeAssessmentService([]);
    final provider = _provider(service)..load();

    await tester.pumpWidget(_wrap(provider));
    await tester.pump();
    await tester.pump();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Mathematics');
    await tester.enterText(fields.at(1), 'Algebra drill');
    await tester.enterText(fields.at(2), 'Page 12, questions 1-10.');
    await tester.tap(find.text('Assign'));
    await tester.pump();
    await tester.pump();

    expect(service.assigns, 1);
    expect(find.text('Algebra drill'), findsOneWidget);
    provider.dispose();
  });
}
