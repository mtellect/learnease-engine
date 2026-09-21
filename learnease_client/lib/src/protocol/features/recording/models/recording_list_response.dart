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
import '../../../features/recording/models/recording.dart' as _iew5yqut;

abstract class RecordingListResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecordingListResponse._({
    required this.items,
    required this.pageNo,
    required this.pageSize,
    required this.total,
    required this.hasMore,
  });

  factory RecordingListResponse({
    required List<_iew5yqut.Recording> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) = _RecordingListResponseImpl;

  factory RecordingListResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecordingListResponse(
      items: _iroxbj0d.Protocol().deserialize<List<_iew5yqut.Recording>>(
        jsonSerialization['items'],
      ),
      pageNo: jsonSerialization['pageNo'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      total: jsonSerialization['total'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_iew5yqut.Recording> items;

  int pageNo;

  int pageSize;

  int total;

  bool hasMore;

  /// Returns a shallow copy of this [RecordingListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecordingListResponse copyWith({
    List<_iew5yqut.Recording>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecordingListResponse',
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
      '__className__': 'RecordingListResponse',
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

class _RecordingListResponseImpl extends RecordingListResponse {
  _RecordingListResponseImpl({
    required List<_iew5yqut.Recording> items,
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

  /// Returns a shallow copy of this [RecordingListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecordingListResponse copyWith({
    List<_iew5yqut.Recording>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  }) {
    return RecordingListResponse(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      pageNo: pageNo ?? this.pageNo,
      pageSize: pageSize ?? this.pageSize,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
