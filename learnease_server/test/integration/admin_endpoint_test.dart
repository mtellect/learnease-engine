import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the admin console (POC ch.12.1).
///
/// The endpoint delegates to [IAdminService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Admin endpoint', (sessionBuilder, endpoints) {
    test('settings round-trip', () async {
      final current = await endpoints.admin.getSettings(sessionBuilder);
      expect(current.cycleLengthWeeks, greaterThan(0));

      final saved = await endpoints.admin.updateSettings(
        sessionBuilder,
        'admin',
        current.copyWith(demoDurationMinutes: 45),
      );
      expect(saved.demoDurationMinutes, 45);

      final audit = await endpoints.admin.listAuditLog(
        sessionBuilder,
        action: 'settings.update',
        limit: 20,
      );
      expect(audit, isNotEmpty);
      expect(audit.first.actorIdentity, 'admin');
    });

    test('users filter by role and freeze writes audit', () async {
      final tutors = await endpoints.admin.listUsers(
        sessionBuilder,
        role: 'tutor',
        pageNo: 1,
        pageSize: 20,
      );
      expect(tutors.items, isNotEmpty);
      expect(
        tutors.items.every((u) => u.role == UserRole.tutor),
        isTrue,
      );

      final frozen = await endpoints.admin.setUserStatus(
        sessionBuilder,
        'admin',
        'tutor-david',
        UserStatus.frozen,
      );
      expect(frozen.status, UserStatus.frozen);

      final audit = await endpoints.admin.listAuditLog(
        sessionBuilder,
        action: 'user.freeze',
        limit: 20,
      );
      expect(audit.any((e) => e.targetId == 'tutor-david'), isTrue);

      // Restore for order-independence.
      final restored = await endpoints.admin.setUserStatus(
        sessionBuilder,
        'admin',
        'tutor-david',
        UserStatus.active,
      );
      expect(restored.status, UserStatus.active);
    });

    test('review queue delegates to the tutor approval flow', () async {
      final queue = await endpoints.admin.reviewQueue(
        sessionBuilder,
        status: 'pending',
      );
      expect(queue, isNotEmpty);

      final approved = await endpoints.admin.approveApplication(
        sessionBuilder,
        'admin',
        queue.first.id,
      );
      expect(approved.status, ApplicationStatus.approved);

      final audit = await endpoints.admin.listAuditLog(
        sessionBuilder,
        action: 'application.approve',
        limit: 20,
      );
      expect(audit.any((e) => e.targetId == approved.id), isTrue);
    });

    test('over-authority discounts are blocked and routed', () async {
      final ok = await endpoints.admin.evaluateDiscount(
        sessionBuilder,
        'agent-bright',
        'sub-kola',
        5,
      );
      expect(ok.allowed, isTrue);

      final blocked = await endpoints.admin.evaluateDiscount(
        sessionBuilder,
        'agent-bright',
        'sub-kola',
        25,
      );
      expect(blocked.allowed, isFalse);
      expect(blocked.reason, contains('agent approval'));

      final audit = await endpoints.admin.listAuditLog(
        sessionBuilder,
        action: 'discount.requires-approval',
        limit: 20,
      );
      expect(audit.any((e) => e.targetId == 'sub-kola'), isTrue);
    });

    test('sub-agent grants round-trip', () async {
      final grants = await endpoints.admin.listSubAgents(
        sessionBuilder,
        'agent-bright',
      );
      expect(grants.any((g) => g.subAgentIdentity == 'sub-kola'), isTrue);

      final saved = await endpoints.admin.grantSubAgent(
        sessionBuilder,
        'admin',
        SubAgentGrant(
          subAgentIdentity: 'sub-ada',
          agentId: 'agent-bright',
          canDiscountPct: 5,
          scopes: const ['leads'],
        ),
      );
      expect(saved.canDiscountPct, 5);

      final again = await endpoints.admin.listSubAgents(
        sessionBuilder,
        'agent-bright',
      );
      expect(again.any((g) => g.subAgentIdentity == 'sub-ada'), isTrue);
    });
  });
}
