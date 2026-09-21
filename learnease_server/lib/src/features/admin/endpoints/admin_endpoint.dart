import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/admin/services/i_admin_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Admin console endpoint (POC ch.12.1).
//
// Thin delegation layer over [IAdminService] (registered via [StartupService]).

/// Platform settings, users, audit trail, review queue and RBAC grants.
class AdminEndpoint extends Endpoint {
  IAdminService get _service => GetIt.instance<IAdminService>();

  /// Platform settings (cycle length, demo duration, retention, floors).
  Future<PlatformSettings> getSettings(Session session) =>
      _service.getSettings(session);

  /// Persists platform settings as [actorIdentity].
  Future<PlatformSettings> updateSettings(
    Session session,
    String actorIdentity,
    PlatformSettings settings,
  ) => _service.updateSettings(session, actorIdentity, settings);

  /// Users with optional role/status/search filter + paging.
  Future<UserListResponse> listUsers(
    Session session, {
    String? role,
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
  }) => _service.listUsers(
    session,
    role: role,
    status: status,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
  );

  /// Freezes or reactivates an account as [actorIdentity].
  Future<ManagedUser> setUserStatus(
    Session session,
    String actorIdentity,
    String identity,
    UserStatus status,
  ) => _service.setUserStatus(session, actorIdentity, identity, status);

  /// Audit trail, newest first.
  Future<List<AuditLogEntry>> listAuditLog(
    Session session, {
    String? actorIdentity,
    String? action,
    int limit = 20,
  }) => _service.listAuditLog(
    session,
    actorIdentity: actorIdentity,
    action: action,
    limit: limit,
  );

  /// Records one audit trail entry (e.g. denied house-figure access).
  Future<AuditLogEntry> recordAudit(
    Session session,
    String actorIdentity,
    UserRole actorRole,
    String action, {
    String? targetType,
    String? targetId,
    String? detail,
  }) => _service.recordAudit(
    session,
    actorIdentity,
    actorRole,
    action,
    targetType: targetType,
    targetId: targetId,
    detail: detail,
  );

  /// Tutor application review queue, optionally filtered by status.
  Future<List<TutorApplication>> reviewQueue(
    Session session, {
    String? status,
  }) => _service.reviewQueue(session, status: status);

  /// Approves a tutor application as [actorIdentity].
  Future<TutorApplication> approveApplication(
    Session session,
    String actorIdentity,
    String id,
  ) => _service.approveApplication(session, actorIdentity, id);

  /// Rejects a tutor application as [actorIdentity].
  Future<TutorApplication> rejectApplication(
    Session session,
    String actorIdentity,
    String id,
  ) => _service.rejectApplication(session, actorIdentity, id);

  /// Scoped grants for one agent's sub-agents.
  Future<List<SubAgentGrant>> listSubAgents(
    Session session,
    String agentId,
  ) => _service.listSubAgents(session, agentId);

  /// Grants (or replaces) a sub-agent's scoped permissions.
  Future<SubAgentGrant> grantSubAgent(
    Session session,
    String actorIdentity,
    SubAgentGrant grant,
  ) => _service.grantSubAgent(session, actorIdentity, grant);

  /// Checks a sub-agent discount against their cap (blocked + routed if over).
  Future<DiscountDecision> evaluateDiscount(
    Session session,
    String agentId,
    String subAgentIdentity,
    double discountPct,
  ) => _service.evaluateDiscount(
    session,
    agentId,
    subAgentIdentity,
    discountPct,
  );
}
