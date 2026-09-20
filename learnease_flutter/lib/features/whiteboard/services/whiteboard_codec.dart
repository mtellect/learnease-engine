import 'dart:convert';
import 'dart:typed_data';

/// Application-level whiteboard/control messages exchanged over the room data
/// channel (see `IRoomAdapter.dataMessages`).
///
/// POC transport is a full-state `sync` (the board's drawables serialized via
/// `flutter_painter`'s `DrawableJsonCodec`) rather than per-op deltas: the SDK
/// exposes no stable drawable ids, so deltas would be fragile. Payloads are
/// small for the POC (strokes/text/shapes; no images).
class WhiteboardMessage {
  /// Wire-format version. Bump on breaking changes.
  static const version = 1;

  /// The tutor's board state (or an empty board). Sent on join and on change.
  static const typeSync = 'sync';

  /// A newly-joined client asks the tutor for the current board.
  static const typeRequestSnapshot = 'request_snapshot';

  /// Tutor grants/revokes student annotation.
  static const typePermission = 'permission';

  /// Tutor-driven leading mode: which surface everyone follows.
  static const typePresent = 'present';

  final String type;
  final Map<String, dynamic> data;

  const WhiteboardMessage(this.type, [this.data = const {}]);

  // ── Constructors ─────────────────────────────────────────────────

  /// Board state (drawables JSON from `DrawableJsonCodec.encodeJson`).
  factory WhiteboardMessage.sync(String drawablesJson) =>
      WhiteboardMessage(typeSync, {'drawables': drawablesJson});

  factory WhiteboardMessage.requestSnapshot() =>
      const WhiteboardMessage(typeRequestSnapshot);

  factory WhiteboardMessage.permission({required bool canAnnotate}) =>
      WhiteboardMessage(typePermission, {'canAnnotate': canAnnotate});

  factory WhiteboardMessage.present({
    required String surface,
    required bool leading,
    required bool locked,
  }) => WhiteboardMessage(typePresent, {
    'surface': surface,
    'leading': leading,
    'locked': locked,
  });

  // ── Typed accessors ──────────────────────────────────────────────

  String? get drawablesJson => data['drawables'] as String?;

  bool get canAnnotate => data['canAnnotate'] == true;

  String? get surface => data['surface'] as String?;

  bool get leading => data['leading'] == true;

  bool get locked => data['locked'] == true;

  // ── Codec ────────────────────────────────────────────────────────

  Uint8List encode() => Uint8List.fromList(
    utf8.encode(jsonEncode({'v': version, 'type': type, ...data})),
  );

  /// Returns null for malformed or unrecognized messages (never throws).
  static WhiteboardMessage? tryDecode(List<int> bytes) {
    try {
      final decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is! Map) return null;
      final type = decoded['type'];
      if (type is! String) return null;
      final data = Map<String, dynamic>.from(decoded)
        ..remove('v')
        ..remove('type');
      return WhiteboardMessage(type, data);
    } catch (_) {
      return null;
    }
  }
}
