import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'ledger_provider_state.freezed.dart';

@freezed
abstract class LedgerProviderState with _$LedgerProviderState {
  const factory LedgerProviderState({
    @Default(false) bool loading,
    String? error,
    LedgerSummary? summary,
  }) = _LedgerProviderState;
}
