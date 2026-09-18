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

abstract class TutorApplicationRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorApplicationRequest._({
    required this.fullName,
    required this.phone,
    required this.email,
    required this.subjectCodes,
    required this.availableSlots,
    required this.kycSubmitted,
  });

  factory TutorApplicationRequest({
    required String fullName,
    required String phone,
    required String email,
    required List<String> subjectCodes,
    required List<String> availableSlots,
    required bool kycSubmitted,
  }) = _TutorApplicationRequestImpl;

  factory TutorApplicationRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorApplicationRequest(
      fullName: jsonSerialization['fullName'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String,
      subjectCodes: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['subjectCodes'],
      ),
      availableSlots: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['availableSlots'],
      ),
      kycSubmitted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['kycSubmitted'],
      ),
    );
  }

  String fullName;

  String phone;

  String email;

  List<String> subjectCodes;

  List<String> availableSlots;

  bool kycSubmitted;

  /// Returns a shallow copy of this [TutorApplicationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorApplicationRequest copyWith({
    String? fullName,
    String? phone,
    String? email,
    List<String>? subjectCodes,
    List<String>? availableSlots,
    bool? kycSubmitted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorApplicationRequest',
      'fullName': fullName,
      'phone': phone,
      'email': email,
      'subjectCodes': subjectCodes.toJson(),
      'availableSlots': availableSlots.toJson(),
      'kycSubmitted': kycSubmitted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorApplicationRequest',
      'fullName': fullName,
      'phone': phone,
      'email': email,
      'subjectCodes': subjectCodes.toJson(),
      'availableSlots': availableSlots.toJson(),
      'kycSubmitted': kycSubmitted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorApplicationRequestImpl extends TutorApplicationRequest {
  _TutorApplicationRequestImpl({
    required String fullName,
    required String phone,
    required String email,
    required List<String> subjectCodes,
    required List<String> availableSlots,
    required bool kycSubmitted,
  }) : super._(
         fullName: fullName,
         phone: phone,
         email: email,
         subjectCodes: subjectCodes,
         availableSlots: availableSlots,
         kycSubmitted: kycSubmitted,
       );

  /// Returns a shallow copy of this [TutorApplicationRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorApplicationRequest copyWith({
    String? fullName,
    String? phone,
    String? email,
    List<String>? subjectCodes,
    List<String>? availableSlots,
    bool? kycSubmitted,
  }) {
    return TutorApplicationRequest(
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      subjectCodes: subjectCodes ?? this.subjectCodes.map((e0) => e0).toList(),
      availableSlots:
          availableSlots ?? this.availableSlots.map((e0) => e0).toList(),
      kycSubmitted: kycSubmitted ?? this.kycSubmitted,
    );
  }
}
