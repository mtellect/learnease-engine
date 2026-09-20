import 'package:learnease_client/learnease_client.dart';

/// Live room session state: token + roster + local media + connection.
///
/// Plain immutable value object (mirrors the freezed states elsewhere
/// without needing another generated file for the POC placeholder).
///

enum RoomConnectionState {
  disconnected,
  connecting,
  connected,
  reconnecting;

  static RoomConnectionState fromString(String connectionState) {
    return switch (connectionState) {
      'connected' => RoomConnectionState.connected,
      'disconnected' => RoomConnectionState.disconnected,
      'connecting' => RoomConnectionState.connecting,
      'reconnecting' => RoomConnectionState.reconnecting,
      _ => RoomConnectionState.disconnected,
    };
  }
}

class RoomProviderState {
  final bool loading;
  final String? error;
  final LiveSessionToken? token;
  final LiveSessionInfo? info;
  final List<LiveParticipant> roster;
  final bool micOn;
  final bool cameraOn;
  final bool sharing;
  final RoomConnectionState connection;

  const RoomProviderState({
    this.loading = false,
    this.error,
    this.token,
    this.info,
    this.roster = const [],
    this.micOn = false,
    this.cameraOn = false,
    this.sharing = false,
    this.connection = RoomConnectionState.disconnected,
  });

  RoomProviderState copyWith({
    bool? loading,
    String? error,
    LiveSessionToken? token,
    LiveSessionInfo? info,
    List<LiveParticipant>? roster,
    bool? micOn,
    bool? cameraOn,
    bool? sharing,
    RoomConnectionState? connection,
  }) => RoomProviderState(
    loading: loading ?? this.loading,
    error: error,
    token: token ?? this.token,
    info: info ?? this.info,
    roster: roster ?? this.roster,
    micOn: micOn ?? this.micOn,
    cameraOn: cameraOn ?? this.cameraOn,
    sharing: sharing ?? this.sharing,
    connection: connection ?? this.connection,
  );
}
