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
import '../../../features/auth/models/user_role.dart' as _it1fawf0;

abstract class LiveParticipant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveParticipant._({
    required this.identity,
    required this.displayName,
    required this.role,
    required this.audioEnabled,
    required this.videoEnabled,
    required this.handRaised,
    required this.isLocal,
  });

  factory LiveParticipant({
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
    required bool audioEnabled,
    required bool videoEnabled,
    required bool handRaised,
    required bool isLocal,
  }) = _LiveParticipantImpl;

  factory LiveParticipant.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveParticipant(
      identity: jsonSerialization['identity'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      audioEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['audioEnabled'],
      ),
      videoEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['videoEnabled'],
      ),
      handRaised: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['handRaised'],
      ),
      isLocal: _isc.BoolJsonExtension.fromJson(jsonSerialization['isLocal']),
    );
  }

  String identity;

  String displayName;

  _it1fawf0.UserRole role;

  bool audioEnabled;

  bool videoEnabled;

  bool handRaised;

  bool isLocal;

  /// Returns a shallow copy of this [LiveParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveParticipant copyWith({
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
    bool? audioEnabled,
    bool? videoEnabled,
    bool? handRaised,
    bool? isLocal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveParticipant',
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
      'audioEnabled': audioEnabled,
      'videoEnabled': videoEnabled,
      'handRaised': handRaised,
      'isLocal': isLocal,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveParticipant',
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
      'audioEnabled': audioEnabled,
      'videoEnabled': videoEnabled,
      'handRaised': handRaised,
      'isLocal': isLocal,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveParticipantImpl extends LiveParticipant {
  _LiveParticipantImpl({
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
    required bool audioEnabled,
    required bool videoEnabled,
    required bool handRaised,
    required bool isLocal,
  }) : super._(
         identity: identity,
         displayName: displayName,
         role: role,
         audioEnabled: audioEnabled,
         videoEnabled: videoEnabled,
         handRaised: handRaised,
         isLocal: isLocal,
       );

  /// Returns a shallow copy of this [LiveParticipant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveParticipant copyWith({
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
    bool? audioEnabled,
    bool? videoEnabled,
    bool? handRaised,
    bool? isLocal,
  }) {
    return LiveParticipant(
      identity: identity ?? this.identity,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      audioEnabled: audioEnabled ?? this.audioEnabled,
      videoEnabled: videoEnabled ?? this.videoEnabled,
      handRaised: handRaised ?? this.handRaised,
      isLocal: isLocal ?? this.isLocal,
    );
  }
}
