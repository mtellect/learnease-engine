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
import '../../../features/home/models/wallet.dart' as _i26bhuzf;

abstract class TutorEarningsResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorEarningsResponse._({
    required this.wallet,
    required this.totalEarned,
    required this.thisMonth,
    required this.pendingPayout,
  });

  factory TutorEarningsResponse({
    required _i26bhuzf.Wallet wallet,
    required double totalEarned,
    required double thisMonth,
    required double pendingPayout,
  }) = _TutorEarningsResponseImpl;

  factory TutorEarningsResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorEarningsResponse(
      wallet: _iroxbj0d.Protocol().deserialize<_i26bhuzf.Wallet>(
        jsonSerialization['wallet'],
      ),
      totalEarned: (jsonSerialization['totalEarned'] as num).toDouble(),
      thisMonth: (jsonSerialization['thisMonth'] as num).toDouble(),
      pendingPayout: (jsonSerialization['pendingPayout'] as num).toDouble(),
    );
  }

  _i26bhuzf.Wallet wallet;

  double totalEarned;

  double thisMonth;

  double pendingPayout;

  /// Returns a shallow copy of this [TutorEarningsResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorEarningsResponse copyWith({
    _i26bhuzf.Wallet? wallet,
    double? totalEarned,
    double? thisMonth,
    double? pendingPayout,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorEarningsResponse',
      'wallet': wallet.toJson(),
      'totalEarned': totalEarned,
      'thisMonth': thisMonth,
      'pendingPayout': pendingPayout,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorEarningsResponse',
      'wallet': wallet.toJsonForProtocol(),
      'totalEarned': totalEarned,
      'thisMonth': thisMonth,
      'pendingPayout': pendingPayout,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorEarningsResponseImpl extends TutorEarningsResponse {
  _TutorEarningsResponseImpl({
    required _i26bhuzf.Wallet wallet,
    required double totalEarned,
    required double thisMonth,
    required double pendingPayout,
  }) : super._(
         wallet: wallet,
         totalEarned: totalEarned,
         thisMonth: thisMonth,
         pendingPayout: pendingPayout,
       );

  /// Returns a shallow copy of this [TutorEarningsResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorEarningsResponse copyWith({
    _i26bhuzf.Wallet? wallet,
    double? totalEarned,
    double? thisMonth,
    double? pendingPayout,
  }) {
    return TutorEarningsResponse(
      wallet: wallet ?? this.wallet.copyWith(),
      totalEarned: totalEarned ?? this.totalEarned,
      thisMonth: thisMonth ?? this.thisMonth,
      pendingPayout: pendingPayout ?? this.pendingPayout,
    );
  }
}
