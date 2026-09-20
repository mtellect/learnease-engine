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
import '../../../features/tutor_management/models/tutor_earning.dart'
    as _ic7mtn7k;

abstract class TutorEarningsSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorEarningsSummary._({
    required this.wallet,
    required this.totalEarned,
    required this.thisMonth,
    required this.pndLocked,
    required this.pndReleasable,
    required this.pndWithdrawable,
    required this.entries,
  });

  factory TutorEarningsSummary({
    required _i26bhuzf.Wallet wallet,
    required double totalEarned,
    required double thisMonth,
    required double pndLocked,
    required double pndReleasable,
    required double pndWithdrawable,
    required List<_ic7mtn7k.TutorEarning> entries,
  }) = _TutorEarningsSummaryImpl;

  factory TutorEarningsSummary.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorEarningsSummary(
      wallet: _iroxbj0d.Protocol().deserialize<_i26bhuzf.Wallet>(
        jsonSerialization['wallet'],
      ),
      totalEarned: (jsonSerialization['totalEarned'] as num).toDouble(),
      thisMonth: (jsonSerialization['thisMonth'] as num).toDouble(),
      pndLocked: (jsonSerialization['pndLocked'] as num).toDouble(),
      pndReleasable: (jsonSerialization['pndReleasable'] as num).toDouble(),
      pndWithdrawable: (jsonSerialization['pndWithdrawable'] as num).toDouble(),
      entries: _iroxbj0d.Protocol().deserialize<List<_ic7mtn7k.TutorEarning>>(
        jsonSerialization['entries'],
      ),
    );
  }

  _i26bhuzf.Wallet wallet;

  double totalEarned;

  double thisMonth;

  double pndLocked;

  double pndReleasable;

  double pndWithdrawable;

  List<_ic7mtn7k.TutorEarning> entries;

  /// Returns a shallow copy of this [TutorEarningsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorEarningsSummary copyWith({
    _i26bhuzf.Wallet? wallet,
    double? totalEarned,
    double? thisMonth,
    double? pndLocked,
    double? pndReleasable,
    double? pndWithdrawable,
    List<_ic7mtn7k.TutorEarning>? entries,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorEarningsSummary',
      'wallet': wallet.toJson(),
      'totalEarned': totalEarned,
      'thisMonth': thisMonth,
      'pndLocked': pndLocked,
      'pndReleasable': pndReleasable,
      'pndWithdrawable': pndWithdrawable,
      'entries': entries.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorEarningsSummary',
      'wallet': wallet.toJsonForProtocol(),
      'totalEarned': totalEarned,
      'thisMonth': thisMonth,
      'pndLocked': pndLocked,
      'pndReleasable': pndReleasable,
      'pndWithdrawable': pndWithdrawable,
      'entries': entries.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorEarningsSummaryImpl extends TutorEarningsSummary {
  _TutorEarningsSummaryImpl({
    required _i26bhuzf.Wallet wallet,
    required double totalEarned,
    required double thisMonth,
    required double pndLocked,
    required double pndReleasable,
    required double pndWithdrawable,
    required List<_ic7mtn7k.TutorEarning> entries,
  }) : super._(
         wallet: wallet,
         totalEarned: totalEarned,
         thisMonth: thisMonth,
         pndLocked: pndLocked,
         pndReleasable: pndReleasable,
         pndWithdrawable: pndWithdrawable,
         entries: entries,
       );

  /// Returns a shallow copy of this [TutorEarningsSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorEarningsSummary copyWith({
    _i26bhuzf.Wallet? wallet,
    double? totalEarned,
    double? thisMonth,
    double? pndLocked,
    double? pndReleasable,
    double? pndWithdrawable,
    List<_ic7mtn7k.TutorEarning>? entries,
  }) {
    return TutorEarningsSummary(
      wallet: wallet ?? this.wallet.copyWith(),
      totalEarned: totalEarned ?? this.totalEarned,
      thisMonth: thisMonth ?? this.thisMonth,
      pndLocked: pndLocked ?? this.pndLocked,
      pndReleasable: pndReleasable ?? this.pndReleasable,
      pndWithdrawable: pndWithdrawable ?? this.pndWithdrawable,
      entries: entries ?? this.entries.map((e0) => e0.copyWith()).toList(),
    );
  }
}
