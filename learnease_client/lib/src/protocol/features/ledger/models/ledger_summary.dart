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
import '../../../features/ledger/models/ledger_entry.dart' as _i20x2xdg;
import '../../../features/ledger/models/wallet_balance.dart' as _ilnog84n;

abstract class LedgerSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerSummary._({
    required this.balances,
    required this.entries,
  });

  factory LedgerSummary({
    required List<_ilnog84n.WalletBalance> balances,
    required List<_i20x2xdg.LedgerEntry> entries,
  }) = _LedgerSummaryImpl;

  factory LedgerSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerSummary(
      balances: _iroxbj0d.Protocol().deserialize<List<_ilnog84n.WalletBalance>>(
        jsonSerialization['balances'],
      ),
      entries: _iroxbj0d.Protocol().deserialize<List<_i20x2xdg.LedgerEntry>>(
        jsonSerialization['entries'],
      ),
    );
  }

  List<_ilnog84n.WalletBalance> balances;

  List<_i20x2xdg.LedgerEntry> entries;

  /// Returns a shallow copy of this [LedgerSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerSummary copyWith({
    List<_ilnog84n.WalletBalance>? balances,
    List<_i20x2xdg.LedgerEntry>? entries,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerSummary',
      'balances': balances.toJson(valueToJson: (v) => v.toJson()),
      'entries': entries.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerSummary',
      'balances': balances.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'entries': entries.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LedgerSummaryImpl extends LedgerSummary {
  _LedgerSummaryImpl({
    required List<_ilnog84n.WalletBalance> balances,
    required List<_i20x2xdg.LedgerEntry> entries,
  }) : super._(
         balances: balances,
         entries: entries,
       );

  /// Returns a shallow copy of this [LedgerSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerSummary copyWith({
    List<_ilnog84n.WalletBalance>? balances,
    List<_i20x2xdg.LedgerEntry>? entries,
  }) {
    return LedgerSummary(
      balances: balances ?? this.balances.map((e0) => e0.copyWith()).toList(),
      entries: entries ?? this.entries.map((e0) => e0.copyWith()).toList(),
    );
  }
}
