import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Platform + agent console backing service (POC ch.12.1).
///
/// Admin CRUD, approval-queue delegation, RBAC grants, platform settings and
/// the audit trail. Every mutating call writes an [AuditLogEntry].
abstract class IAdminService {
  /// Platform settings (cycle length, demo duration, retention, floors).
  Future<PlatformSettings> getSettings(Session session);

  /// Persists platform settings; audited as the acting [actorIdentity].
  Future<PlatformSettings> updateSettings(
    Session session,
    String actorIdentity,
    PlatformSettings settings,
  );

  /// Users with optional role/status/search filter + paging.
  Future<UserListResponse> listUsers(
    Session session, {
    String? role,
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
  });

  /// Freezes or reactivates an account (misconduct / KYC lapse); audited.
  Future<ManagedUser> setUserStatus(
    Session session,
    String actorIdentity,
    String identity,
    UserStatus status,
  );

  /// Audit trail, newest first.
  Future<List<AuditLogEntry>> listAuditLog(
    Session session, {
    String? actorIdentity,
    String? action,
    int limit = 20,
  });

  /// Records one audit trail entry (e.g. denied house-figure access).
  Future<AuditLogEntry> recordAudit(
    Session session,
    String actorIdentity,
    UserRole actorRole,
    String action, {
    String? targetType,
    String? targetId,
    String? detail,
  });

  /// Tutor application review queue (delegates to tutor management).
  Future<List<TutorApplication>> reviewQueue(
    Session session, {
    String? status,
  });

  /// Approves a tutor application as [actorIdentity]; audited.
  Future<TutorApplication> approveApplication(
    Session session,
    String actorIdentity,
    String id,
  );

  /// Rejects a tutor application as [actorIdentity]; audited.
  Future<TutorApplication> rejectApplication(
    Session session,
    String actorIdentity,
    String id,
  );

  /// Scoped grants for one agent's sub-agents.
  Future<List<SubAgentGrant>> listSubAgents(Session session, String agentId);

  /// Grants (or replaces) a sub-agent's scoped permissions; audited.
  Future<SubAgentGrant> grantSubAgent(
    Session session,
    String actorIdentity,
    SubAgentGrant grant,
  );

  /// Checks a sub-agent discount against their cap. Over-authority attempts
  /// are blocked and routed as an audit entry for the agent (ch.12.1 edge).
  Future<DiscountDecision> evaluateDiscount(
    Session session,
    String agentId,
    String subAgentIdentity,
    double discountPct,
  );
}
