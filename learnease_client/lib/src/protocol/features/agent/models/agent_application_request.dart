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
import 'package:learnease_client/src/protocol/protocol.dart' as _iroxbj0d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class AgentApplicationRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentApplicationRequest._({
    required this.academyName,
    required this.description,
    required this.phone,
    required this.email,
    required this.subjectCodes,
    required this.seatTier,
  });

  factory AgentApplicationRequest({
    required String academyName,
    required String description,
    required String phone,
    required String email,
    required List<String> subjectCodes,
    required String seatTier,
  }) = _AgentApplicationRequestImpl;

  factory AgentApplicationRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AgentApplicationRequest(
      academyName: jsonSerialization['academyName'] as String,
      description: jsonSerialization['description'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String,
      subjectCodes: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['subjectCodes'],
      ),
      seatTier: jsonSerialization['seatTier'] as String,
    );
  }

  String academyName;

  String description;

  String phone;

  String email;

  List<String> subjectCodes;

  String seatTier;

  /// Returns a shallow copy of this [AgentApplicationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentApplicationRequest copyWith({
    String? academyName,
    String? description,
    String? phone,
    String? email,
    List<String>? subjectCodes,
    String? seatTier,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentApplicationRequest',
      'academyName': academyName,
      'description': description,
      'phone': phone,
      'email': email,
      'subjectCodes': subjectCodes.toJson(),
      'seatTier': seatTier,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentApplicationRequest',
      'academyName': academyName,
      'description': description,
      'phone': phone,
      'email': email,
      'subjectCodes': subjectCodes.toJson(),
      'seatTier': seatTier,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AgentApplicationRequestImpl extends AgentApplicationRequest {
  _AgentApplicationRequestImpl({
    required String academyName,
    required String description,
    required String phone,
    required String email,
    required List<String> subjectCodes,
    required String seatTier,
  }) : super._(
         academyName: academyName,
         description: description,
         phone: phone,
         email: email,
         subjectCodes: subjectCodes,
         seatTier: seatTier,
       );

  /// Returns a shallow copy of this [AgentApplicationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentApplicationRequest copyWith({
    String? academyName,
    String? description,
    String? phone,
    String? email,
    List<String>? subjectCodes,
    String? seatTier,
  }) {
    return AgentApplicationRequest(
      academyName: academyName ?? this.academyName,
      description: description ?? this.description,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      subjectCodes: subjectCodes ?? this.subjectCodes.map((e0) => e0).toList(),
      seatTier: seatTier ?? this.seatTier,
    );
  }
}
