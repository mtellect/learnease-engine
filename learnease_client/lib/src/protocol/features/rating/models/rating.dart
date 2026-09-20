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
import '../../../features/rating/models/rating_target.dart' as _i9i0uh0d;

abstract class Rating
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Rating._({
    required this.id,
    required this.targetType,
    required this.targetId,
    required this.tutorId,
    required this.stars,
    this.comment,
    required this.raterRole,
    required this.createdAt,
  });

  factory Rating({
    required String id,
    required _i9i0uh0d.RatingTarget targetType,
    required String targetId,
    required String tutorId,
    required int stars,
    String? comment,
    required _it1fawf0.UserRole raterRole,
    required DateTime createdAt,
  }) = _RatingImpl;

  factory Rating.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rating(
      id: jsonSerialization['id'] as String,
      targetType: _i9i0uh0d.RatingTarget.fromJson(
        (jsonSerialization['targetType'] as String),
      ),
      targetId: jsonSerialization['targetId'] as String,
      tutorId: jsonSerialization['tutorId'] as String,
      stars: jsonSerialization['stars'] as int,
      comment: jsonSerialization['comment'] as String?,
      raterRole: _it1fawf0.UserRole.fromJson(
        (jsonSerialization['raterRole'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  _i9i0uh0d.RatingTarget targetType;

  String targetId;

  String tutorId;

  int stars;

  String? comment;

  _it1fawf0.UserRole raterRole;

  DateTime createdAt;

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Rating copyWith({
    String? id,
    _i9i0uh0d.RatingTarget? targetType,
    String? targetId,
    String? tutorId,
    int? stars,
    String? comment,
    _it1fawf0.UserRole? raterRole,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rating',
      'id': id,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      'tutorId': tutorId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'raterRole': raterRole.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rating',
      'id': id,
      'targetType': targetType.toJson(),
      'targetId': targetId,
      'tutorId': tutorId,
      'stars': stars,
      if (comment != null) 'comment': comment,
      'raterRole': raterRole.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RatingImpl extends Rating {
  _RatingImpl({
    required String id,
    required _i9i0uh0d.RatingTarget targetType,
    required String targetId,
    required String tutorId,
    required int stars,
    String? comment,
    required _it1fawf0.UserRole raterRole,
    required DateTime createdAt,
  }) : super._(
         id: id,
         targetType: targetType,
         targetId: targetId,
         tutorId: tutorId,
         stars: stars,
         comment: comment,
         raterRole: raterRole,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Rating]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Rating copyWith({
    String? id,
    _i9i0uh0d.RatingTarget? targetType,
    String? targetId,
    String? tutorId,
    int? stars,
    Object? comment = _Undefined,
    _it1fawf0.UserRole? raterRole,
    DateTime? createdAt,
  }) {
    return Rating(
      id: id ?? this.id,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      tutorId: tutorId ?? this.tutorId,
      stars: stars ?? this.stars,
      comment: comment is String? ? comment : this.comment,
      raterRole: raterRole ?? this.raterRole,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
