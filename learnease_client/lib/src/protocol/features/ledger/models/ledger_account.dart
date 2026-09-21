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
import '../../../features/ledger/models/wallet_kind.dart' as _ic3mcyqq;

abstract class LedgerAccount
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerAccount._({
    required this.id,
    required this.kind,
    required this.ownerId,
    required this.name,
    this.subledger,
  });

  factory LedgerAccount({
    required String id,
    required _ic3mcyqq.WalletKind kind,
    required String ownerId,
    required String name,
    String? subledger,
  }) = _LedgerAccountImpl;

  factory LedgerAccount.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerAccount(
      id: jsonSerialization['id'] as String,
      kind: _ic3mcyqq.WalletKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      ownerId: jsonSerialization['ownerId'] as String,
      name: jsonSerialization['name'] as String,
      subledger: jsonSerialization['subledger'] as String?,
    );
  }

  String id;

  _ic3mcyqq.WalletKind kind;

  String ownerId;

  String name;

  String? subledger;

  /// Returns a shallow copy of this [LedgerAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerAccount copyWith({
    String? id,
    _ic3mcyqq.WalletKind? kind,
    String? ownerId,
    String? name,
    String? subledger,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerAccount',
      'id': id,
      'kind': kind.toJson(),
      'ownerId': ownerId,
      'name': name,
      if (subledger != null) 'subledger': subledger,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerAccount',
      'id': id,
      'kind': kind.toJson(),
      'ownerId': ownerId,
      'name': name,
      if (subledger != null) 'subledger': subledger,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerAccountImpl extends LedgerAccount {
  _LedgerAccountImpl({
    required String id,
    required _ic3mcyqq.WalletKind kind,
    required String ownerId,
    required String name,
    String? subledger,
  }) : super._(
         id: id,
         kind: kind,
         ownerId: ownerId,
         name: name,
         subledger: subledger,
       );

  /// Returns a shallow copy of this [LedgerAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerAccount copyWith({
    String? id,
    _ic3mcyqq.WalletKind? kind,
    String? ownerId,
    String? name,
    Object? subledger = _Undefined,
  }) {
    return LedgerAccount(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      subledger: subledger is String? ? subledger : this.subledger,
    );
  }
}
