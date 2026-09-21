import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Notification service contract (POC ch.10.1).
///
/// Channel abstraction over stub senders: email + push are live (log-only in
/// the POC mock), SMS is stubbed and critical-only. Transactional events
/// (payments, withdrawals) bypass preferences and always send.
abstract class INotificationService {
  /// Preferences for [identity], seeded with the settings-page defaults.
  Future<NotificationPreference> getPreferences(
    Session session,
    String identity,
  );

  /// Persists channel preferences for [identity].
  Future<NotificationPreference> setPreferences(
    Session session,
    NotificationPreference preference,
  );

  /// Sends [event] to [recipientIdentity] and records every channel attempt.
  ///
  /// Returns the created log entries (newest last). Never throws for
  /// delivery failures — those are recorded as `failed` entries instead.
  Future<List<NotificationLogEntry>> send(
    Session session,
    String event,
    String recipientIdentity,
    String title,
    String body, {
    bool transactional = false,
    bool critical = false,
  });

  /// Delivery log for [identity], newest first.
  Future<List<NotificationLogEntry>> log(
    Session session,
    String identity, {
    int limit = 20,
  });
}
