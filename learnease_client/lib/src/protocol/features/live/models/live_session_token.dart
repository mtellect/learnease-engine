/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class LiveSessionToken
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveSessionToken._({
    required this.token,
    required this.url,
    required this.roomName,
    required this.identity,
    required this.expiresAt,
  });

  factory LiveSessionToken({
    required String token,
    required String url,
    required String roomName,
    required String identity,
    required DateTime expiresAt,
  }) = _LiveSessionTokenImpl;

  factory LiveSessionToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveSessionToken(
      token: jsonSerialization['token'] as String,
      url: jsonSerialization['url'] as String,
      roomName: jsonSerialization['roomName'] as String,
      identity: jsonSerialization['identity'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String token;

  String url;

  String roomName;

  String identity;

  DateTime expiresAt;

  /// Returns a shallow copy of this [LiveSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveSessionToken copyWith({
    String? token,
    String? url,
    String? roomName,
    String? identity,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveSessionToken',
      'token': token,
      'url': url,
      'roomName': roomName,
      'identity': identity,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveSessionToken',
      'token': token,
      'url': url,
      'roomName': roomName,
      'identity': identity,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveSessionTokenImpl extends LiveSessionToken {
  _LiveSessionTokenImpl({
    required String token,
    required String url,
    required String roomName,
    required String identity,
    required DateTime expiresAt,
  }) : super._(
         token: token,
         url: url,
         roomName: roomName,
         identity: identity,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [LiveSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveSessionToken copyWith({
    String? token,
    String? url,
    String? roomName,
    String? identity,
    DateTime? expiresAt,
  }) {
    return LiveSessionToken(
      token: token ?? this.token,
      url: url ?? this.url,
      roomName: roomName ?? this.roomName,
      identity: identity ?? this.identity,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
