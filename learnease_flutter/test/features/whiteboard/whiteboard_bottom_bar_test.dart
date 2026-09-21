import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider.dart';
import 'package:learnease_flutter/features/whiteboard/services/i_room_adapter.dart';
import 'package:learnease_flutter/features/whiteboard/services/i_room_service.dart';
import 'package:learnease_flutter/features/whiteboard/services/mock_room_adapter.dart';
import 'package:learnease_flutter/features/whiteboard/widgets/whiteboard_bottom_bar.dart';
import 'package:provider/provider.dart';

class _FakeRoomService implements IRoomService {
  _FakeRoomService({IRoomAdapter? adapter})
    : adapter = adapter ?? MockRoomAdapter();

  final IRoomAdapter adapter;

  @override
  IRoomAdapter get roomAdapter => adapter;

  @override
  Future<LiveSessionToken> sessionToken(LiveJoinRequest request) async =>
      LiveSessionToken(
        token: 'mock',
        url: 'ws://mock',
        roomName: 'class-${request.sessionId}',
        identity: request.identity,
        expiresAt: DateTime.now().add(const Duration(hours: 1)),
      );

  @override
  Future<LiveSessionInfo> sessionInfo(String sessionId) async =>
      LiveSessionInfo(
        sessionId: sessionId,
        roomName: 'class-$sessionId',
        subject: 'Mathematics',
        topic: 'Fractions',
        status: 'live',
        recordingEnabled: false,
      );

  @override
  Future<List<LiveParticipant>> participants(String sessionId) async =>
      const [];

  @override
  Future<List<LiveChatMessage>> listMessages(String sessionId) async =>
      const [];

  @override
  Future<LiveChatMessage> sendMessage({
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required UserRole authorRole,
    required String text,
  }) async => LiveChatMessage(
    id: 'msg-test-1',
    sessionId: sessionId,
    authorIdentity: authorIdentity,
    authorName: authorName,
    authorRole: authorRole,
    text: text,
    sentAt: DateTime.now(),
    isSystem: false,
  );
}

/// Mock adapter with camera permission denied; records `setCameraEnabled` calls.
class _DeniedCameraAdapter extends MockRoomAdapter {
  final cameraCalls = <bool>[];

  @override
  bool get cameraPermissionDenied => true;

  @override
  Future<void> setCameraEnabled(bool enabled) async {
    cameraCalls.add(enabled);
    await super.setCameraEnabled(enabled);
  }
}

Widget _wrap(RoomProvider room) => ChangeNotifierProvider<RoomProvider>.value(
  value: room,
  child: const MaterialApp(home: Scaffold(body: WhiteboardBottomBar())),
);

void main() {
  testWidgets('media controls toggle room state', (tester) async {
    final service = _FakeRoomService();
    final room = RoomProvider(service)..join('s1');

    await tester.pumpWidget(_wrap(room));
    // join(): resolve token/info, subscribe, then mock connect (~800ms).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump();

    expect(room.connection, RoomConnectionState.connected);
    expect(room.cameraOn, isTrue);
    expect(room.micOn, isTrue);

    await tester.tap(find.text('Camera'));
    await tester.pump();
    expect(room.cameraOn, isFalse);

    await tester.tap(find.text('Mic'));
    await tester.pump();
    expect(room.micOn, isFalse);

    await tester.tap(find.text('Share'));
    await tester.pump();
    expect(room.sharing, isTrue);

    await tester.tap(find.text('Raise hand'));
    await tester.pump();
    expect(room.roster.any((p) => p.isLocal && p.handRaised), isTrue);

    room.dispose();
  });

  testWidgets('leave turns off media and disconnects', (tester) async {
    final service = _FakeRoomService();
    final room = RoomProvider(service)..join('s1');

    await tester.pumpWidget(_wrap(room));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump();

    expect(room.connection, RoomConnectionState.connected);
    expect(room.cameraOn, isTrue);
    expect(room.micOn, isTrue);

    await tester.runAsync(() => room.leave());
    await tester.pump();

    expect(room.cameraOn, isFalse);
    expect(room.micOn, isFalse);
    expect(room.sharing, isFalse);
    expect(room.connection, RoomConnectionState.disconnected);

    room.dispose();
  });

  testWidgets('camera toggle skips retry once permission is denied', (
    tester,
  ) async {
    final adapter = _DeniedCameraAdapter();
    final room = RoomProvider(_FakeRoomService(adapter: adapter))..join('s1');

    await tester.pumpWidget(_wrap(room));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump();

    // Mock connects with the camera on; turning it off is allowed.
    await room.toggleCamera();
    await tester.pump();
    expect(room.cameraOn, isFalse);
    expect(adapter.cameraCalls, [false]);

    // Turning it back on is skipped while permission is denied.
    await room.toggleCamera();
    await tester.pump();
    expect(adapter.cameraCalls, [false]);

    room.dispose();
  });
}
