import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_chat_page.dart';
import 'package:learnease_flutter/features/whiteboard/providers/chat_provider.dart';
import 'package:learnease_flutter/features/whiteboard/services/i_room_service.dart';
import 'package:provider/provider.dart';

/// In-memory chat: history + send, with canned tutor messages.
class _FakeChatService implements IRoomService {
  _FakeChatService(this.messages);

  final List<LiveChatMessage> messages;

  int sends = 0;

  @override
  Future<List<LiveChatMessage>> listMessages(String sessionId) async =>
      List<LiveChatMessage>.unmodifiable(messages);

  @override
  Future<LiveChatMessage> sendMessage({
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required UserRole authorRole,
    required String text,
  }) async {
    sends++;
    final message = LiveChatMessage(
      id: 'msg-new-$sends',
      sessionId: sessionId,
      authorIdentity: authorIdentity,
      authorName: authorName,
      authorRole: authorRole,
      text: text,
      sentAt: DateTime.now(),
      isSystem: false,
    );
    messages.add(message);
    return message;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

LiveChatMessage _chat(String id, String text, {bool system = false}) =>
    LiveChatMessage(
      id: id,
      sessionId: 's1',
      authorIdentity: system ? 'system' : 'tutor-jane',
      authorName: system ? 'Learnease' : 'Jane',
      authorRole: system ? UserRole.admin : UserRole.tutor,
      text: text,
      sentAt: DateTime.now(),
      isSystem: system,
    );

Widget _wrap(ChatProvider chat) => ChangeNotifierProvider<ChatProvider>.value(
  value: chat,
  child: const MaterialApp(home: Scaffold(body: WhiteboardChatPage())),
);

ChatProvider _provider(_FakeChatService service) => ChatProvider(
  service,
  sessionId: 's1',
  authorIdentity: 'student-adaeze',
  authorName: 'Adaeze',
  authorRole: UserRole.student,
);

void main() {
  testWidgets('chat renders history + system notices', (tester) async {
    final chat = _provider(
      _FakeChatService([
        _chat('m1', 'Session started.', system: true),
        _chat('m2', 'Welcome to fractions.'),
      ]),
    )..load();

    await tester.pumpWidget(_wrap(chat));
    await tester.pump();
    await tester.pump();

    expect(find.text('Session started.'), findsOneWidget);
    expect(find.text('Welcome to fractions.'), findsOneWidget);
    chat.dispose();
  });

  testWidgets('chat send appends the message and clears the field', (
    tester,
  ) async {
    final service = _FakeChatService([_chat('m1', 'Welcome.')]);
    final chat = _provider(service)..load();

    await tester.pumpWidget(_wrap(chat));
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField), '  On it!  ');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();
    await tester.pump();

    expect(service.sends, 1);
    expect(find.text('On it!'), findsOneWidget);
    expect(find.text('  On it!  '), findsNothing);
    chat.dispose();
  });

  testWidgets('chat empty send is ignored', (tester) async {
    final service = _FakeChatService([_chat('m1', 'Welcome.')]);
    final chat = _provider(service)..load();

    await tester.pumpWidget(_wrap(chat));
    await tester.pump();
    await tester.pump();

    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(service.sends, 0);
    chat.dispose();
  });
}
