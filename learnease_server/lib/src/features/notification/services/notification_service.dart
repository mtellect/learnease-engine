import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_notification_service.dart';

/// Notification service (POC ch.10.1): channel abstraction over stub senders.
///
/// Email + push are live as log-only senders; SMS is stubbed and used for
/// critical events only. State is held per server instance (mock); persisted
/// logic replaces these bodies WITHOUT changing the signatures.
class NotificationService implements INotificationService {
  final Map<String, NotificationPreference> _preferences = {};
  final List<NotificationLogEntry> _log = [];
  int _seq = 700;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  NotificationPreference _defaults(String identity) => NotificationPreference(
    identity: identity,
    pushReminders: true,
    pushMessages: true,
    pushHomework: false,
    emailDigest: false,
    emailPayments: true,
    emailMarketing: false,
  );

  /// Maps an event to the (push-topic, email-topic) preference gates.
  /// Unknown events default to both channels on so nothing is silently
  /// dropped; callers mark truly critical sends transactional instead.
  (bool Function(NotificationPreference),
      bool Function(NotificationPreference))
  _gatesFor(String event) {
    switch (event) {
      case 'reminder':
        return ((p) => p.pushReminders, (_) => false);
      case 'message':
        return ((p) => p.pushMessages, (_) => false);
      case 'homework':
      case 'take-home':
      case 'grade':
        return ((p) => p.pushHomework, (_) => false);
      case 'digest':
        return ((_) => false, (p) => p.emailDigest);
      case 'marketing':
        return ((_) => false, (p) => p.emailMarketing);
      case 'payment':
      case 'withdrawal':
      case 'payout':
        return ((_) => false, (p) => p.emailPayments);
      default:
        return ((_) => true, (_) => true);
    }
  }

  NotificationLogEntry _record({
    required String event,
    required String recipientIdentity,
    required NotificationChannel channel,
    required NotificationStatus status,
    required String title,
    required String body,
    String? detail,
  }) {
    final entry = NotificationLogEntry(
      id: _nextId('ntf'),
      event: event,
      recipientIdentity: recipientIdentity,
      channel: channel,
      status: status,
      title: title,
      body: body,
      detail: detail,
      createdAt: DateTime.now(),
    );
    _log.add(entry);
    return entry;
  }

  @override
  Future<NotificationPreference> getPreferences(
    Session session,
    String identity,
  ) async {
    return _preferences.putIfAbsent(identity, () => _defaults(identity));
  }

  @override
  Future<NotificationPreference> setPreferences(
    Session session,
    NotificationPreference preference,
  ) async {
    _preferences[preference.identity] = preference;
    return preference;
  }

  @override
  Future<List<NotificationLogEntry>> send(
    Session session,
    String event,
    String recipientIdentity,
    String title,
    String body, {
    bool transactional = false,
    bool critical = false,
  }) async {
    final prefs = await getPreferences(session, recipientIdentity);
    final (pushGate, emailGate) = _gatesFor(event);
    final created = <NotificationLogEntry>[];

    final pushOn = transactional || pushGate(prefs);
    if (pushOn) {
      // POC stand-in for an expired push token: identities carrying
      // 'expired' fail push and fall back to email (spec edge case).
      if (recipientIdentity.contains('expired')) {
        created.add(
          _record(
            event: event,
            recipientIdentity: recipientIdentity,
            channel: NotificationChannel.push,
            status: NotificationStatus.failed,
            title: title,
            body: body,
            detail: 'Push token expired; falling back to email.',
          ),
        );
        created.add(
          _record(
            event: event,
            recipientIdentity: recipientIdentity,
            channel: NotificationChannel.email,
            status: NotificationStatus.sent,
            title: title,
            body: body,
            detail: 'Fallback after expired push token.',
          ),
        );
      } else {
        created.add(
          _record(
            event: event,
            recipientIdentity: recipientIdentity,
            channel: NotificationChannel.push,
            status: NotificationStatus.sent,
            title: title,
            body: body,
          ),
        );
      }
    }

    final emailOn = transactional || emailGate(prefs);
    if (emailOn && !(pushOn && recipientIdentity.contains('expired'))) {
      created.add(
        _record(
          event: event,
          recipientIdentity: recipientIdentity,
          channel: NotificationChannel.email,
          status: NotificationStatus.sent,
          title: title,
          body: body,
        ),
      );
    }

    // SMS is stubbed in the POC and only attempted for critical events.
    if (critical) {
      created.add(
        _record(
          event: event,
          recipientIdentity: recipientIdentity,
          channel: NotificationChannel.sms,
          status: NotificationStatus.queued,
          title: title,
          body: body,
          detail: 'SMS stubbed (POC ch.10.1); full SMS lands in Phase 3.',
        ),
      );
    }

    return created;
  }

  @override
  Future<List<NotificationLogEntry>> log(
    Session session,
    String identity, {
    int limit = 20,
  }) async {
    final entries = _log
        .where((e) => e.recipientIdentity == identity)
        .toList()
        .reversed
        .take(limit < 1 ? 20 : limit)
        .toList();
    return entries;
  }
}
