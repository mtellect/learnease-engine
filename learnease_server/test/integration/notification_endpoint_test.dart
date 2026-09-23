import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for notifications (POC ch.10.1).
///
/// The endpoint delegates to [INotificationService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Notification endpoint', (sessionBuilder, endpoints) {
    test('preferences round-trip with settings-page defaults', () async {
      final prefs = await endpoints.notification.getPreferences(
        sessionBuilder,
        'parent-adaeze',
      );
      expect(prefs.identity, 'parent-adaeze');
      expect(prefs.pushReminders, isTrue);
      expect(prefs.pushMessages, isTrue);
      expect(prefs.pushHomework, isFalse);
      expect(prefs.emailDigest, isFalse);
      expect(prefs.emailPayments, isTrue);
      expect(prefs.emailMarketing, isFalse);

      final saved = await endpoints.notification.setPreferences(
        sessionBuilder,
        prefs.copyWith(pushReminders: false),
      );
      expect(saved.pushReminders, isFalse);

      final reloaded = await endpoints.notification.getPreferences(
        sessionBuilder,
        'parent-adaeze',
      );
      expect(reloaded.pushReminders, isFalse);
    });

    test('muted topics are skipped', () async {
      final sent = await endpoints.notification.send(
        sessionBuilder,
        'reminder',
        'parent-quiet',
        'Class soon',
        'Maths starts in 30 minutes.',
        transactional: false,
        critical: false,
      );
      // Push reminders default on; email has no reminder topic.
      expect(sent.map((e) => e.channel), [NotificationChannel.push]);
      expect(sent.first.status, NotificationStatus.sent);
    });

    test('transactional events bypass muted preferences', () async {
      await endpoints.notification.setPreferences(
        sessionBuilder,
        NotificationPreference(
          identity: 'tutor-broke',
          pushReminders: false,
          pushMessages: false,
          pushHomework: false,
          emailDigest: false,
          emailPayments: false,
          emailMarketing: false,
        ),
      );

      final sent = await endpoints.notification.send(
        sessionBuilder,
        'withdrawal',
        'tutor-broke',
        'Withdrawal approved',
        '₦1,000 is on its way.',
        transactional: true,
        critical: false,
      );
      expect(
        sent.map((e) => e.channel),
        containsAll([NotificationChannel.email, NotificationChannel.push]),
      );
      expect(
        sent.every((e) => e.status == NotificationStatus.sent),
        isTrue,
      );
    });

    test('expired push token falls back to email', () async {
      final sent = await endpoints.notification.send(
        sessionBuilder,
        'message',
        'student-expired',
        'New message',
        'Jane sent you a message.',
        transactional: false,
        critical: false,
      );
      final push = sent.firstWhere(
        (e) => e.channel == NotificationChannel.push,
      );
      expect(push.status, NotificationStatus.failed);
      expect(push.detail, contains('expired'));

      final fallback = sent.firstWhere(
        (e) => e.channel == NotificationChannel.email,
      );
      expect(fallback.status, NotificationStatus.sent);
    });

    test('critical events queue an SMS stub entry', () async {
      final plain = await endpoints.notification.send(
        sessionBuilder,
        'reminder',
        'parent-adaeze',
        'Class soon',
        'Maths starts in 30 minutes.',
        transactional: false,
        critical: false,
      );
      expect(
        plain.any((e) => e.channel == NotificationChannel.sms),
        isFalse,
      );

      final critical = await endpoints.notification.send(
        sessionBuilder,
        'reminder',
        'parent-adaeze',
        'Class starting',
        'Maths starts in 5 minutes.',
        transactional: false,
        critical: true,
      );
      final sms = critical.firstWhere(
        (e) => e.channel == NotificationChannel.sms,
      );
      expect(sms.status, NotificationStatus.queued);
    });

    test('log returns newest-first entries for the identity', () async {
      // Digest is muted by default, so opt in before sending.
      final prefs = await endpoints.notification.getPreferences(
        sessionBuilder,
        'parent-logged',
      );
      await endpoints.notification.setPreferences(
        sessionBuilder,
        prefs.copyWith(emailDigest: true),
      );

      await endpoints.notification.send(
        sessionBuilder,
        'digest',
        'parent-logged',
        'Weekly digest',
        'Your week in review.',
        transactional: false,
        critical: false,
      );
      await endpoints.notification.send(
        sessionBuilder,
        'digest',
        'parent-logged',
        'Weekly digest',
        'Your week in review.',
        transactional: false,
        critical: false,
      );

      final entries = await endpoints.notification.log(
        sessionBuilder,
        'parent-logged',
        limit: 20,
      );
      expect(entries.length, greaterThanOrEqualTo(2));
      expect(
        entries.every((e) => e.recipientIdentity == 'parent-logged'),
        isTrue,
      );
      for (var i = 0; i + 1 < entries.length; i++) {
        expect(
          entries[i].createdAt.isAfter(entries[i + 1].createdAt) ||
              entries[i].createdAt.isAtSameMomentAs(entries[i + 1].createdAt),
          isTrue,
        );
      }
    });

    test('withdrawal emits a transactional receipt (emitter)', () async {
      await endpoints.tutorManagement.requestWithdrawal(
        sessionBuilder,
        'tutor-jane',
        1000,
      );

      final entries = await endpoints.notification.log(
        sessionBuilder,
        'tutor-jane',
        limit: 20,
      );
      expect(
        entries.any(
          (e) =>
              e.event == 'withdrawal' && e.channel == NotificationChannel.email,
        ),
        isTrue,
      );
    });

    test('offer acceptance emits a payment receipt (emitter)', () async {
      final enrollment = await endpoints.enrollment.acceptOffer(
        sessionBuilder,
        'offer-1',
      );

      final entries = await endpoints.notification.log(
        sessionBuilder,
        enrollment.parentId,
        limit: 20,
      );
      expect(
        entries.any(
          (e) => e.event == 'payment' && e.channel == NotificationChannel.email,
        ),
        isTrue,
      );
    });
  });
}
