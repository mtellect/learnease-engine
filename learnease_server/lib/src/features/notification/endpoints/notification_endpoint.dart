import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/notification/services/i_notification_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Notification endpoint (POC ch.10.1).
//
// Thin delegation layer over [INotificationService] (registered via
// [StartupService]). Channel senders are log-only stubs in the POC mock.

/// Preferences, sending, and the delivery log.
class NotificationEndpoint extends Endpoint {
  INotificationService get _service => GetIt.instance<INotificationService>();

  /// Preferences for [identity], seeded with the settings-page defaults.
  Future<NotificationPreference> getPreferences(
    Session session,
    String identity,
  ) => _service.getPreferences(session, identity);

  /// Persists channel preferences for [identity].
  Future<NotificationPreference> setPreferences(
    Session session,
    NotificationPreference preference,
  ) => _service.setPreferences(session, preference);

  /// Sends [event] and records every channel attempt.
  Future<List<NotificationLogEntry>> send(
    Session session,
    String event,
    String recipientIdentity,
    String title,
    String body, {
    bool transactional = false,
    bool critical = false,
  }) => _service.send(
    session,
    event,
    recipientIdentity,
    title,
    body,
    transactional: transactional,
    critical: critical,
  );

  /// Delivery log for [identity], newest first.
  Future<List<NotificationLogEntry>> log(
    Session session,
    String identity, {
    int limit = 20,
  }) => _service.log(session, identity, limit: limit);
}
