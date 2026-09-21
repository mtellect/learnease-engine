import 'package:learnease_client/learnease_client.dart';

export 'package:learnease_client/learnease_client.dart'
    show NotificationPreference, NotificationLogEntry;

/// Notification preferences + delivery log backend contract (POC ch.10.1).
abstract class INotificationService {
  Future<NotificationPreference> getPreferences(String identity);

  Future<NotificationPreference> setPreferences(
    NotificationPreference preference,
  );

  Future<List<NotificationLogEntry>> log(String identity, {int limit = 20});
}
