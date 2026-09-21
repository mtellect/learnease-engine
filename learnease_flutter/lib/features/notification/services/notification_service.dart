import 'package:learnease_client/learnease_client.dart';

import 'i_notification_service.dart';

export 'i_notification_service.dart';

/// Thin wrapper over the generated notification endpoint.
class NotificationService implements INotificationService {
  final EndpointNotification _notification;

  NotificationService({required this._notification});

  @override
  Future<NotificationPreference> getPreferences(String identity) =>
      _notification.getPreferences(identity);

  @override
  Future<NotificationPreference> setPreferences(
    NotificationPreference preference,
  ) => _notification.setPreferences(preference);

  @override
  Future<List<NotificationLogEntry>> log(String identity, {int limit = 20}) =>
      _notification.log(identity, limit: limit);
}
