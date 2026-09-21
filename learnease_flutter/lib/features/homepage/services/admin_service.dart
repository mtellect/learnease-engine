import 'package:learnease_client/learnease_client.dart';

import 'i_admin_service.dart';

export 'i_admin_service.dart';

/// Thin wrapper over the generated admin endpoint.
class AdminService implements IAdminService {
  final EndpointAdmin _admin;

  AdminService({required this._admin});

  @override
  Future<PlatformSettings> getSettings() => _admin.getSettings();

  @override
  Future<PlatformSettings> updateSettings(
    String actorIdentity,
    PlatformSettings settings,
  ) => _admin.updateSettings(actorIdentity, settings);

  @override
  Future<UserListResponse> listUsers({
    String? role,
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
  }) => _admin.listUsers(
    role: role,
    status: status,
    search: search,
    pageNo: pageNo,
    pageSize: pageSize,
  );

  @override
  Future<ManagedUser> setUserStatus(
    String actorIdentity,
    String identity,
    UserStatus status,
  ) => _admin.setUserStatus(actorIdentity, identity, status);

  @override
  Future<List<AuditLogEntry>> listAuditLog({
    String? actorIdentity,
    String? action,
    int limit = 20,
  }) => _admin.listAuditLog(
    actorIdentity: actorIdentity,
    action: action,
    limit: limit,
  );

  @override
  Future<List<TutorApplication>> reviewQueue({String? status}) =>
      _admin.reviewQueue(status: status);

  @override
  Future<TutorApplication> approveApplication(
    String actorIdentity,
    String id,
  ) => _admin.approveApplication(actorIdentity, id);

  @override
  Future<TutorApplication> rejectApplication(String actorIdentity, String id) =>
      _admin.rejectApplication(actorIdentity, id);

  @override
  Future<List<SubAgentGrant>> listSubAgents(String agentId) =>
      _admin.listSubAgents(agentId);

  @override
  Future<SubAgentGrant> grantSubAgent(
    String actorIdentity,
    SubAgentGrant grant,
  ) => _admin.grantSubAgent(actorIdentity, grant);

  @override
  Future<DiscountDecision> evaluateDiscount(
    String agentId,
    String subAgentIdentity,
    double discountPct,
  ) => _admin.evaluateDiscount(agentId, subAgentIdentity, discountPct);
}
