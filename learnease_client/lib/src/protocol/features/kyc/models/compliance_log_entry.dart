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

abstract class ComplianceLogEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComplianceLogEntry._({
    required this.id,
    required this.userId,
    required this.action,
    this.detail,
    this.idHash,
    this.ipAddress,
    this.deviceInfo,
    required this.timestamp,
  });

  factory ComplianceLogEntry({
    required String id,
    required String userId,
    required String action,
    String? detail,
    String? idHash,
    String? ipAddress,
    String? deviceInfo,
    required DateTime timestamp,
  }) = _ComplianceLogEntryImpl;

  factory ComplianceLogEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComplianceLogEntry(
      id: jsonSerialization['id'] as String,
      userId: jsonSerialization['userId'] as String,
      action: jsonSerialization['action'] as String,
      detail: jsonSerialization['detail'] as String?,
      idHash: jsonSerialization['idHash'] as String?,
      ipAddress: jsonSerialization['ipAddress'] as String?,
      deviceInfo: jsonSerialization['deviceInfo'] as String?,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String id;

  String userId;

  String action;

  String? detail;

  String? idHash;

  String? ipAddress;

  String? deviceInfo;

  DateTime timestamp;

  /// Returns a shallow copy of this [ComplianceLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComplianceLogEntry copyWith({
    String? id,
    String? userId,
    String? action,
    String? detail,
    String? idHash,
    String? ipAddress,
    String? deviceInfo,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComplianceLogEntry',
      'id': id,
      'userId': userId,
      'action': action,
      if (detail != null) 'detail': detail,
      if (idHash != null) 'idHash': idHash,
      if (ipAddress != null) 'ipAddress': ipAddress,
      if (deviceInfo != null) 'deviceInfo': deviceInfo,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComplianceLogEntry',
      'id': id,
      'userId': userId,
      'action': action,
      if (detail != null) 'detail': detail,
      if (idHash != null) 'idHash': idHash,
      if (ipAddress != null) 'ipAddress': ipAddress,
      if (deviceInfo != null) 'deviceInfo': deviceInfo,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComplianceLogEntryImpl extends ComplianceLogEntry {
  _ComplianceLogEntryImpl({
    required String id,
    required String userId,
    required String action,
    String? detail,
    String? idHash,
    String? ipAddress,
    String? deviceInfo,
    required DateTime timestamp,
  }) : super._(
         id: id,
         userId: userId,
         action: action,
         detail: detail,
         idHash: idHash,
         ipAddress: ipAddress,
         deviceInfo: deviceInfo,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [ComplianceLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComplianceLogEntry copyWith({
    String? id,
    String? userId,
    String? action,
    Object? detail = _Undefined,
    Object? idHash = _Undefined,
    Object? ipAddress = _Undefined,
    Object? deviceInfo = _Undefined,
    DateTime? timestamp,
  }) {
    return ComplianceLogEntry(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      detail: detail is String? ? detail : this.detail,
      idHash: idHash is String? ? idHash : this.idHash,
      ipAddress: ipAddress is String? ? ipAddress : this.ipAddress,
      deviceInfo: deviceInfo is String? ? deviceInfo : this.deviceInfo,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
