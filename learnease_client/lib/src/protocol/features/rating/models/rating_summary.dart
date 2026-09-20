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

abstract class RatingSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RatingSummary._({
    required this.average,
    required this.count,
    required this.distribution,
  });

  factory RatingSummary({
    required double average,
    required int count,
    required List<int> distribution,
  }) = _RatingSummaryImpl;

  factory RatingSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RatingSummary(
      average: (jsonSerialization['average'] as num).toDouble(),
      count: jsonSerialization['count'] as int,
      distribution: _iroxbj0d.Protocol().deserialize<List<int>>(
        jsonSerialization['distribution'],
      ),
    );
  }

  double average;

  int count;

  List<int> distribution;

  /// Returns a shallow copy of this [RatingSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RatingSummary copyWith({
    double? average,
    int? count,
    List<int>? distribution,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RatingSummary',
      'average': average,
      'count': count,
      'distribution': distribution.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RatingSummary',
      'average': average,
      'count': count,
      'distribution': distribution.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RatingSummaryImpl extends RatingSummary {
  _RatingSummaryImpl({
    required double average,
    required int count,
    required List<int> distribution,
  }) : super._(
         average: average,
         count: count,
         distribution: distribution,
       );

  /// Returns a shallow copy of this [RatingSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RatingSummary copyWith({
    double? average,
    int? count,
    List<int>? distribution,
  }) {
    return RatingSummary(
      average: average ?? this.average,
      count: count ?? this.count,
      distribution: distribution ?? this.distribution.map((e0) => e0).toList(),
    );
  }
}
