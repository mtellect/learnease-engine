import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/tutor_management/services/i_tutor_management_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_admin_service.dart';

/// Admin console backing service (POC ch.12.1): canned, in-memory data.
///
/// State is held per server instance (mock); persisted logic replaces these
/// bodies WITHOUT changing the signatures.
class AdminService implements IAdminService {
  AdminService(this._tutors) {
    _seed();
  }

  final ITutorManagementService _tutors;

  PlatformSettings _settings = PlatformSettings(
    cycleLengthWeeks: 4,
    demoDurationMinutes: 30,
    recordingRetentionDays: 90,
    agentFloorPct: 10,
    withdrawalAutoApproveCap: 50000,
  );
  final List<ManagedUser> _users = [];
  final List<AuditLogEntry> _auditLog = [];
  final List<SubAgentGrant> _grants = [];
  int _seq = 800;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  void _seed() {
    final now = DateTime.now();
    _users.addAll([
      ManagedUser(
        identity: 'tutor-jane',
        displayName: 'Jane',
        role: UserRole.tutor,
        status: UserStatus.active,
        agentId: 'house',
        createdAt: now.subtract(const Duration(days: 40)),
      ),
      ManagedUser(
        identity: 'tutor-david',
        displayName: 'David',
        role: UserRole.tutor,
        status: UserStatus.active,
        agentId: 'house',
        createdAt: now.subtract(const Duration(days: 32)),
      ),
      ManagedUser(
        identity: 'student-adaeze',
        displayName: 'Adaeze',
        role: UserRole.student,
        status: UserStatus.active,
        agentId: 'house',
        createdAt: now.subtract(const Duration(days: 20)),
      ),
      ManagedUser(
        identity: 'agent-bright',
        displayName: 'Bright Academy',
        role: UserRole.agent,
        status: UserStatus.active,
        createdAt: now.subtract(const Duration(days: 60)),
      ),
      ManagedUser(
        identity: 'sub-kola',
        displayName: 'Kola (sub-agent)',
        role: UserRole.agent,
        status: UserStatus.active,
        agentId: 'agent-bright',
        createdAt: now.subtract(const Duration(days: 10)),
      ),
    ]);
    _grants.add(
      SubAgentGrant(
        subAgentIdentity: 'sub-kola',
        agentId: 'agent-bright',
        canDiscountPct: 10,
        scopes: const ['leads', 'enrollments'],
      ),
    );
  }

  void _audit({
    required String actorIdentity,
    required UserRole actorRole,
    required String action,
    String? targetType,
    String? targetId,
    String? detail,
  }) {
    _auditLog.add(
      AuditLogEntry(
        id: _nextId('audit'),
        actorIdentity: actorIdentity,
        actorRole: actorRole,
        action: action,
        targetType: targetType,
        targetId: targetId,
        detail: detail,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<PlatformSettings> getSettings(Session session) async => _settings;

  @override
  Future<PlatformSettings> updateSettings(
    Session session,
    String actorIdentity,
    PlatformSettings settings,
  ) async {
    _settings = settings;
    _audit(
      actorIdentity: actorIdentity,
      actorRole: UserRole.admin,
      action: 'settings.update',
      detail: 'Platform settings updated.',
    );
    return _settings;
  }

  @override
  Future<UserListResponse> listUsers(
    Session session, {
    String? role,
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
  }) async {
    var items = _users.toList();
    if (role != null && role.isNotEmpty) {
      items = items.where((u) => u.role.name == role).toList();
    }
    if (status != null && status.isNotEmpty) {
      items = items.where((u) => u.status.name == status).toList();
    }
    if (search != null && search.isNotEmpty) {
      final q = search.toLowerCase();
      items = items
          .where(
            (u) =>
                u.displayName.toLowerCase().contains(q) ||
                u.identity.toLowerCase().contains(q),
          )
          .toList();
    }

    final total = items.length;
    final safePage = pageNo < 1 ? 1 : pageNo;
    final safeSize = pageSize < 1 ? 20 : pageSize;
    final start = ((safePage - 1) * safeSize).clamp(0, total);
    final end = (start + safeSize).clamp(0, total);
    return UserListResponse(
      items: items.sublist(start, end),
      pageNo: safePage,
      pageSize: safeSize,
      total: total,
      hasMore: end < total,
    );
  }

  @override
  Future<ManagedUser> setUserStatus(
    Session session,
    String actorIdentity,
    String identity,
    UserStatus status,
  ) async {
    final index = _users.indexWhere((u) => u.identity == identity);
    if (index < 0) throw Exception('User $identity not found.');
    final updated = _users[index].copyWith(status: status);
    _users[index] = updated;
    _audit(
      actorIdentity: actorIdentity,
      actorRole: UserRole.admin,
      action: status == UserStatus.frozen ? 'user.freeze' : 'user.unfreeze',
      targetType: 'user',
      targetId: identity,
    );
    return updated;
  }

  @override
  Future<List<AuditLogEntry>> listAuditLog(
    Session session, {
    String? actorIdentity,
    String? action,
    int limit = 20,
  }) async {
    var entries = _auditLog.toList();
    if (actorIdentity != null && actorIdentity.isNotEmpty) {
      entries = entries.where((e) => e.actorIdentity == actorIdentity).toList();
    }
    if (action != null && action.isNotEmpty) {
      entries = entries.where((e) => e.action == action).toList();
    }
    return entries.reversed.take(limit < 1 ? 20 : limit).toList();
  }

  @override
  Future<AuditLogEntry> recordAudit(
    Session session,
    String actorIdentity,
    UserRole actorRole,
    String action, {
    String? targetType,
    String? targetId,
    String? detail,
  }) async {
    _audit(
      actorIdentity: actorIdentity,
      actorRole: actorRole,
      action: action,
      targetType: targetType,
      targetId: targetId,
      detail: detail,
    );
    return _auditLog.last;
  }

  @override
  Future<List<TutorApplication>> reviewQueue(
    Session session, {
    String? status,
  }) => _tutors.listApplications(session, status: status);

  @override
  Future<TutorApplication> approveApplication(
    Session session,
    String actorIdentity,
    String id,
  ) async {
    final approved = await _tutors.approveApplication(session, id);
    _audit(
      actorIdentity: actorIdentity,
      actorRole: UserRole.admin,
      action: 'application.approve',
      targetType: 'tutor-application',
      targetId: id,
    );
    return approved;
  }

  @override
  Future<TutorApplication> rejectApplication(
    Session session,
    String actorIdentity,
    String id,
  ) async {
    final rejected = await _tutors.rejectApplication(session, id);
    _audit(
      actorIdentity: actorIdentity,
      actorRole: UserRole.admin,
      action: 'application.reject',
      targetType: 'tutor-application',
      targetId: id,
    );
    return rejected;
  }

  @override
  Future<List<SubAgentGrant>> listSubAgents(
    Session session,
    String agentId,
  ) async {
    return _grants.where((g) => g.agentId == agentId).toList();
  }

  @override
  Future<SubAgentGrant> grantSubAgent(
    Session session,
    String actorIdentity,
    SubAgentGrant grant,
  ) async {
    final index = _grants.indexWhere(
      (g) => g.subAgentIdentity == grant.subAgentIdentity,
    );
    if (index < 0) {
      _grants.add(grant);
    } else {
      _grants[index] = grant;
    }
    _audit(
      actorIdentity: actorIdentity,
      actorRole: UserRole.admin,
      action: 'subagent.grant',
      targetType: 'sub-agent',
      targetId: grant.subAgentIdentity,
      detail: 'Discount cap ${grant.canDiscountPct}% · ${grant.scopes}.',
    );
    return grant;
  }

  @override
  Future<DiscountDecision> evaluateDiscount(
    Session session,
    String agentId,
    String subAgentIdentity,
    double discountPct,
  ) async {
    SubAgentGrant? grant;
    for (final g in _grants) {
      if (g.agentId == agentId && g.subAgentIdentity == subAgentIdentity) {
        grant = g;
      }
    }
    final cap = grant?.canDiscountPct ?? 0;
    if (discountPct <= cap) {
      return DiscountDecision(
        allowed: true,
        reason: 'Within the ${cap}% authority cap.',
      );
    }
    // Over-authority: block + route to the agent as an audit entry (12.1).
    _audit(
      actorIdentity: subAgentIdentity,
      actorRole: UserRole.agent,
      action: 'discount.requires-approval',
      targetType: 'sub-agent',
      targetId: subAgentIdentity,
      detail:
          'Requested ${discountPct}% exceeds the ${cap}% cap; routed to $agentId.',
    );
    return DiscountDecision(
      allowed: false,
      reason: 'Requires agent approval: exceeds the ${cap}% cap.',
    );
  }
}
