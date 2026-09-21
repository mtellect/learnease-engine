import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'notification_provider_state.freezed.dart';

@freezed
abstract class NotificationProviderState with _$NotificationProviderState {
  const factory NotificationProviderState({
    @Default(false) bool loading,
    String? error,
    NotificationPreference? preferences,
    @Default([]) List<NotificationLogEntry> recent,
  }) = _NotificationProviderState;
}
