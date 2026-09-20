import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_painter/flutter_painter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_board_page.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';
import 'package:learnease_flutter/features/whiteboard/providers/whiteboard_provider.dart';
import 'package:learnease_flutter/features/whiteboard/services/i_room_adapter.dart';
import 'package:learnease_flutter/features/whiteboard/services/whiteboard_codec.dart';
import 'package:provider/provider.dart';

/// Controllable fake transport so tests can simulate a remote peer.
class _FakeRoomAdapter implements IRoomAdapter {
  final _roster = StreamController<List<LiveParticipant>>.broadcast();
  final _mic = StreamController<bool>.broadcast();
  final _camera = StreamController<bool>.broadcast();
  final _sharing = StreamController<bool>.broadcast();
  final _conn = StreamController<RoomConnectionState>.broadcast();
  final _data = StreamController<RoomDataMessage>.broadcast();

  final sent = <List<int>>[];

  @override
  Stream<List<LiveParticipant>> get roster => _roster.stream;
  @override
  Stream<bool> get micEnabled => _mic.stream;
  @override
  Stream<bool> get cameraEnabled => _camera.stream;
  @override
  Stream<bool> get sharingScreen => _sharing.stream;
  @override
  Stream<RoomConnectionState> get connectionState => _conn.stream;
  @override
  Stream<RoomDataMessage> get dataMessages => _data.stream;

  @override
  Future<void> connect({required String url, required String token}) async {}
  @override
  Future<void> disconnect() async {}
  @override
  Future<void> setMicEnabled(bool enabled) async {}
  @override
  Future<void> setCameraEnabled(bool enabled) async {}
  @override
  Future<void> setScreenShare(bool enabled) async {}
  @override
  Future<void> muteParticipant(String identity) async {}
  @override
  Future<void> removeParticipant(String identity) async {}
  @override
  Future<void> setHandRaised(bool raised) async {}

  @override
  Future<void> sendData(List<int> bytes, {bool reliable = true}) async {
    sent.add(bytes);
  }

  @override
  Widget? videoViewFor(String identity) => null;

  @override
  Widget? screenShareView() => null;

  @override
  bool cameraPermissionDenied = false;

  /// Simulate a message arriving from a remote participant.
  void emitRemote(List<int> bytes) =>
      _data.add(RoomDataMessage(data: Uint8List.fromList(bytes)));

  void emitConnected() => _conn.add(RoomConnectionState.connected);

  List<WhiteboardMessage> messagesOfType(String type) => sent
      .map(WhiteboardMessage.tryDecode)
      .whereType<WhiteboardMessage>()
      .where((m) => m.type == type)
      .toList();

  Future<void> dispose() async {
    await _roster.close();
    await _mic.close();
    await _camera.close();
    await _sharing.close();
    await _conn.close();
    await _data.close();
  }
}

void main() {
  group('WhiteboardMessage', () {
    test('round-trips sync / permission / present', () {
      final sync = WhiteboardMessage.tryDecode(
        WhiteboardMessage.sync('[]').encode(),
      );
      expect(sync?.type, WhiteboardMessage.typeSync);
      expect(sync?.drawablesJson, '[]');

      final perm = WhiteboardMessage.tryDecode(
        WhiteboardMessage.permission(canAnnotate: true).encode(),
      );
      expect(perm?.type, WhiteboardMessage.typePermission);
      expect(perm?.canAnnotate, isTrue);

      final present = WhiteboardMessage.tryDecode(
        WhiteboardMessage.present(
          surface: 'board',
          leading: true,
          locked: false,
        ).encode(),
      );
      expect(present?.type, WhiteboardMessage.typePresent);
      expect(present?.surface, 'board');
      expect(present?.leading, isTrue);
      expect(present?.locked, isFalse);
    });

    test('returns null for malformed input', () {
      expect(WhiteboardMessage.tryDecode([1, 2, 3]), isNull);
      expect(WhiteboardMessage.tryDecode('not json'.codeUnits), isNull);
    });
  });

  group('WhiteboardProvider', () {
    test('tutor can annotate; student cannot', () async {
      final tutor = WhiteboardProvider(
        adapter: _FakeRoomAdapter(),
        isTutor: true,
      );
      final student = WhiteboardProvider(
        adapter: _FakeRoomAdapter(),
        isTutor: false,
      );
      expect(tutor.value.canAnnotate, isTrue);
      expect(student.value.canAnnotate, isFalse);
      tutor.dispose();
      student.dispose();
    });

    test('tutor grant broadcasts permission; student applies it', () async {
      final tutorAdapter = _FakeRoomAdapter();
      final studentAdapter = _FakeRoomAdapter();
      final tutor = WhiteboardProvider(adapter: tutorAdapter, isTutor: true);
      final student = WhiteboardProvider(
        adapter: studentAdapter,
        isTutor: false,
      );

      tutor.grantAnnotation(true);
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final perm = tutorAdapter.messagesOfType(
        WhiteboardMessage.typePermission,
      );
      expect(perm, isNotEmpty);

      studentAdapter.emitRemote(perm.last.encode());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(student.value.canAnnotate, isTrue);

      tutor.dispose();
      student.dispose();
      await tutorAdapter.dispose();
      await studentAdapter.dispose();
    });

    test('student does not broadcast board changes when read-only', () async {
      final adapter = _FakeRoomAdapter();
      final student = WhiteboardProvider(adapter: adapter, isTutor: false);

      adapter.emitConnected();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      adapter.sent.clear();

      // Trigger a controller change (adding a drawable).
      student.controller.addDrawables([
        LineFactory().create(const Offset(0, 0), Paint()),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 250));

      expect(adapter.messagesOfType(WhiteboardMessage.typeSync), isEmpty);
      student.dispose();
      await adapter.dispose();
    });

    test('student applies a remote sync into the controller', () async {
      final adapter = _FakeRoomAdapter();
      final student = WhiteboardProvider(adapter: adapter, isTutor: false);
      final codec = DrawableJsonCodec();

      final drawable = LineFactory().create(
        const Offset(5, 5),
        Paint()
          ..color = Colors.black
          ..strokeWidth = 2,
      );
      final json = await codec.encodeJson([drawable]);

      adapter.emitRemote(WhiteboardMessage.sync(json).encode());
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(student.controller.drawables, isNotEmpty);
      student.dispose();
      await adapter.dispose();
    });

    test('present updates leading surface state', () async {
      final adapter = _FakeRoomAdapter();
      final student = WhiteboardProvider(adapter: adapter, isTutor: false);

      adapter.emitRemote(
        WhiteboardMessage.present(
          surface: 'chat',
          leading: true,
          locked: true,
        ).encode(),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(student.value.presentSurface, WhiteboardSurface.chat);
      expect(student.value.locked, isTrue);
      student.dispose();
      await adapter.dispose();
    });
  });

  group('WhiteboardBoardPage', () {
    testWidgets('tutor sees canvas + toolbar', (tester) async {
      final provider = WhiteboardProvider(
        adapter: _FakeRoomAdapter(),
        isTutor: true,
      );
      await tester.pumpWidget(
        ChangeNotifierProvider<WhiteboardProvider>.value(
          value: provider,
          child: const MaterialApp(home: Scaffold(body: WhiteboardBoardPage())),
        ),
      );
      expect(find.byType(FlutterPainter), findsOneWidget);
      expect(find.text('Pen'), findsOneWidget);
      provider.dispose();
    });

    testWidgets('read-only student sees canvas but no toolbar', (tester) async {
      final provider = WhiteboardProvider(
        adapter: _FakeRoomAdapter(),
        isTutor: false,
      );
      await tester.pumpWidget(
        ChangeNotifierProvider<WhiteboardProvider>.value(
          value: provider,
          child: const MaterialApp(home: Scaffold(body: WhiteboardBoardPage())),
        ),
      );
      expect(find.byType(FlutterPainter), findsOneWidget);
      expect(find.text('Pen'), findsNothing);
      provider.dispose();
    });
  });
}
