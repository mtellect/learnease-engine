import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';

import '../services/i_room_service.dart';

/// Live room chat state: message list + send lifecycle (POC ch.6.3).
class ChatState {
  final bool loading;
  final bool sending;
  final String? error;
  final List<LiveChatMessage> messages;

  const ChatState({
    this.loading = false,
    this.sending = false,
    this.error,
    this.messages = const [],
  });

  ChatState copyWith({
    bool? loading,
    bool? sending,
    String? error,
    List<LiveChatMessage>? messages,
  }) => ChatState(
    loading: loading ?? this.loading,
    sending: sending ?? this.sending,
    error: error,
    messages: messages ?? this.messages,
  );
}

/// Room chat for one live session: loads history, posts messages, and
/// surfaces `isSystem` room events (observer joins, recording notices).
///
/// Per-session provider — created by the whiteboard shell alongside
/// [RoomProvider], never a get_it singleton.
class ChatProvider extends SafeValueNotifier<ChatState> {
  final IRoomService _service;
  final String sessionId;
  final String authorIdentity;
  final String authorName;
  final UserRole authorRole;

  ChatProvider(
    this._service, {
    required this.sessionId,
    required this.authorIdentity,
    required this.authorName,
    required this.authorRole,
  }) : super(const ChatState());

  bool get loading => value.loading;
  bool get sending => value.sending;
  String? get error => value.error;
  List<LiveChatMessage> get messages => value.messages;

  /// Loads the room history (idempotent).
  Future<void> load() async {
    if (value.loading || value.messages.isNotEmpty) return;
    update((s) => s.copyWith(loading: true, error: null));
    try {
      final messages = await _service.listMessages(sessionId);
      update((s) => s.copyWith(messages: messages, loading: false));
    } catch (e) {
      update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  /// Refreshes history (picks up system events + others' messages).
  Future<void> refresh() async {
    update((s) => s.copyWith(loading: true, error: null));
    try {
      final messages = await _service.listMessages(sessionId);
      update((s) => s.copyWith(messages: messages, loading: false));
    } catch (e) {
      update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  /// Posts a message as the local participant; appends it on success.
  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || value.sending) return;
    update((s) => s.copyWith(sending: true, error: null));
    try {
      final message = await _service.sendMessage(
        sessionId: sessionId,
        authorIdentity: authorIdentity,
        authorName: authorName,
        authorRole: authorRole,
        text: trimmed,
      );
      update(
        (s) => s.copyWith(
          messages: [...s.messages, message],
          sending: false,
        ),
      );
    } catch (e) {
      update((s) => s.copyWith(error: '$e', sending: false));
    }
  }
}
