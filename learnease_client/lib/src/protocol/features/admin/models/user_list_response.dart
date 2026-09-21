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
import '../../../features/admin/models/managed_user.dart' as _ihpuz8he;

abstract class UserListResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserListResponse._({
    required this.items,
    required this.pageNo,
    required this.pageSize,
    required this.total,
    required this.hasMore,
  });

  factory UserListResponse({
    required List<_ihpuz8he.ManagedUser> items,
    required int pageNo,
    required int pageSize,
    required int total,
    required bool hasMore,
  }) = _UserListResponseImpl;

  factory UserListResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserListResponse(
      items: _iroxbj0d.Protocol().deserialize<List<_ihpuz8he.ManagedUser>>(
        jsonSerialization['items'],
      ),
      pageNo: jsonSerialization['pageNo'] as int,
      pageSize: jsonSerialization['pageSize'] as int,
      total: jsonSerialization['total'] as int,
      hasMore: _isc.BoolJsonExtension.fromJson(jsonSerialization['hasMore']),
    );
  }

  List<_ihpuz8he.ManagedUser> items;

  int pageNo;

  int pageSize;

  int total;

  bool hasMore;

  /// Returns a shallow copy of this [UserListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserListResponse copyWith({
    List<_ihpuz8he.ManagedUser>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserListResponse',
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
      '__className__': 'UserListResponse',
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

class _UserListResponseImpl extends UserListResponse {
  _UserListResponseImpl({
    required List<_ihpuz8he.ManagedUser> items,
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

  /// Returns a shallow copy of this [UserListResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserListResponse copyWith({
    List<_ihpuz8he.ManagedUser>? items,
    int? pageNo,
    int? pageSize,
    int? total,
    bool? hasMore,
  }) {
    return UserListResponse(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      pageNo: pageNo ?? this.pageNo,
      pageSize: pageSize ?? this.pageSize,
      total: total ?? this.total,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
