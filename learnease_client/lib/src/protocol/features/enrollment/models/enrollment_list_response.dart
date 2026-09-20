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
import '../../../features/enrollment/models/enrollment.dart' as _i7zwisxd;

abstract class EnrollmentListResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EnrollmentListResponse._({
    required this.items,
    required this.pageNo,
    required this.pageSize,
    required this.total,
    required this.hasMore,
  });

  factory EnrollmentListResponse({
    required List<_i7zwisxd.Enrollment> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) = _EnrollmentListResponseImpl;

  factory EnrollmentListResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return EnrollmentListResponse(
      items: _iroxbj0d.Protocol().deserialize<List<_i7zwisxd.Enrollment>>(
        jsonSerialization['items'],
      ),
      pageNo: jsonSerialization['pageNo'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      total: jsonSerialization['total'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_i7zwisxd.Enrollment> items;

  int pageNo;

  int pageSize;

  int total;

  bool hasMore;

  /// Returns a shallow copy of this [EnrollmentListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EnrollmentListResponse copyWith({
    List<_i7zwisxd.Enrollment>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnrollmentListResponse',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'pageNo': pageNo,
      'pageSize': pageSize,
      'total': total,
      'hasMore': hasMore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnrollmentListResponse',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'pageNo': pageNo,
      'pageSize': pageSize,
      'total': total,
      'hasMore': hasMore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EnrollmentListResponseImpl extends EnrollmentListResponse {
  _EnrollmentListResponseImpl({
    required List<_i7zwisxd.Enrollment> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) : super._(
         items: items,
         pageNo: pageNo,
         pageSize: pageSize,
         total: total,
         hasMore: hasMore,
       );

  /// Returns a shallow copy of this [EnrollmentListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EnrollmentListResponse copyWith({
    List<_i7zwisxd.Enrollment>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  }) {
    return EnrollmentListResponse(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      pageNo: pageNo ?? this.pageNo,
      pageSize: pageSize ?? this.pageSize,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
