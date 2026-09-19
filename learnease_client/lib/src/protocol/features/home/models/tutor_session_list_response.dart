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
import '../../../features/home/models/class_session.dart' as _i1089f49;
import '../../../features/home/models/session_status_counts.dart' as _i7vtzuso;

abstract class TutorSessionListResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorSessionListResponse._({
    required this.items,
    required this.pageNo,
    required this.pageSize,
    required this.total,
    required this.hasMore,
    required this.counts,
  });

  factory TutorSessionListResponse({
    required List<_i1089f49.ClassSession> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
    required _i7vtzuso.SessionStatusCounts counts,
  }) = _TutorSessionListResponseImpl;

  factory TutorSessionListResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorSessionListResponse(
      items: _iroxbj0d.Protocol().deserialize<List<_i1089f49.ClassSession>>(
        jsonSerialization['items'],
      ),
      pageNo: jsonSerialization['pageNo'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      total: jsonSerialization['total'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
      counts: _iroxbj0d.Protocol().deserialize<_i7vtzuso.SessionStatusCounts>(
        jsonSerialization['counts'],
      ),
    );
  }

  List<_i1089f49.ClassSession> items;

  int pageNo;

  int pageSize;

  int total;

  bool hasMore;

  _i7vtzuso.SessionStatusCounts counts;

  /// Returns a shallow copy of this [TutorSessionListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorSessionListResponse copyWith({
    List<_i1089f49.ClassSession>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
    _i7vtzuso.SessionStatusCounts? counts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorSessionListResponse',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'pageNo': pageNo,
      'pageSize': pageSize,
      'total': total,
      'hasMore': hasMore,
      'counts': counts.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorSessionListResponse',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'pageNo': pageNo,
      'pageSize': pageSize,
      'total': total,
      'hasMore': hasMore,
      'counts': counts.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorSessionListResponseImpl extends TutorSessionListResponse {
  _TutorSessionListResponseImpl({
    required List<_i1089f49.ClassSession> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
    required _i7vtzuso.SessionStatusCounts counts,
  }) : super._(
         items: items,
         pageNo: pageNo,
         pageSize: pageSize,
         total: total,
         hasMore: hasMore,
         counts: counts,
       );

  /// Returns a shallow copy of this [TutorSessionListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorSessionListResponse copyWith({
    List<_i1089f49.ClassSession>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
    _i7vtzuso.SessionStatusCounts? counts,
  }) {
    return TutorSessionListResponse(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      pageNo: pageNo ?? this.pageNo,
      pageSize: pageSize ?? this.pageSize,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
      counts: counts ?? this.counts.copyWith(),
    );
  }
}
