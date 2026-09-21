import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';

import '../services/i_notification_service.dart';
import 'notification_provider_state.dart';

export 'notification_provider_state.dart';

/// Notification preferences + recent delivery log (POC ch.10.1).
///
/// dey_chop provider convention: ValueNotifier + freezed state.
/// POC placeholder identity until auth supplies the real profile.
class NotificationProvider
    extends SafeValueNotifier<NotificationProviderState> {
  final INotificationService _service;

  NotificationProvider(this._service)
    : super(const NotificationProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  NotificationPreference? get preferences => value.preferences;
  List<NotificationLogEntry> get recent => value.recent;

  /// Demo identity used across the POC until auth lands.
  static const demoIdentity = 'parent-adaeze';

  void _update(
    NotificationProviderState Function(NotificationProviderState) cb,
  ) => update(cb);

  Future<void> load([String identity = demoIdentity]) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final preferences = await _service.getPreferences(identity);
      final recent = await _service.log(identity);
      _update(
        (s) => s.copyWith(
          preferences: preferences,
          recent: recent,
          loading: false,
        ),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  /// Preferences, loading them first when the page opened before they
  /// arrived. Never returns null unless the backend is unreachable.
  Future<NotificationPreference?> ensurePreferences() async {
    if (value.preferences != null) return value.preferences;
    await load();
    return value.preferences;
  }

  Future<void> setPreferences(NotificationPreference preference) async {
    try {
      final saved = await _service.setPreferences(preference);
      _update((s) => s.copyWith(preferences: saved, error: null));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
    }
  }
}
