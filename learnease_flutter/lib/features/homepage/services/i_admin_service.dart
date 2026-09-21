import 'package:learnease_client/learnease_client.dart';

export 'package:learnease_client/learnease_client.dart'
    show
        PlatformSettings,
        ManagedUser,
        UserListResponse,
        UserStatus,
        AuditLogEntry,
        SubAgentGrant,
        DiscountDecision;

/// Platform + agent console backend contract (POC ch.12.1).
abstract class IAdminService {
  Future<PlatformSettings> getSettings();

  Future<PlatformSettings> updateSettings(
    String actorIdentity,
    PlatformSettings settings,
  );

  Future<UserListResponse> listUsers({
    String? role,
    String? status,
    String? search,
    int pageNo = 1,
    int pageSize = 20,
  });

  Future<ManagedUser> setUserStatus(
    String actorIdentity,
    String identity,
    UserStatus status,
  );

  Future<List<AuditLogEntry>> listAuditLog({
    String? actorIdentity,
    String? action,
    int limit = 20,
  });

  Future<List<TutorApplication>> reviewQueue({String? status});

  Future<TutorApplication> approveApplication(String actorIdentity, String id);

  Future<TutorApplication> rejectApplication(String actorIdentity, String id);

  Future<List<SubAgentGrant>> listSubAgents(String agentId);

  Future<SubAgentGrant> grantSubAgent(
    String actorIdentity,
    SubAgentGrant grant,
  );

  Future<DiscountDecision> evaluateDiscount(
    String agentId,
    String subAgentIdentity,
    double discountPct,
  );
}
