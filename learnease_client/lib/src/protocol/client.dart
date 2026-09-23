/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:learnease_client/src/protocol/features/admin/models/audit_log_entry.dart'
    as _ilq1gd7n;
import 'package:learnease_client/src/protocol/features/admin/models/discount_decision.dart'
    as _iwfdycqj;
import 'package:learnease_client/src/protocol/features/admin/models/managed_user.dart'
    as _ij25r8b0;
import 'package:learnease_client/src/protocol/features/admin/models/platform_settings.dart'
    as _ilptsar4;
import 'package:learnease_client/src/protocol/features/admin/models/sub_agent_grant.dart'
    as _in48tofw;
import 'package:learnease_client/src/protocol/features/admin/models/user_list_response.dart'
    as _iaz6hm8v;
import 'package:learnease_client/src/protocol/features/admin/models/user_status.dart'
    as _if8t6azg;
import 'package:learnease_client/src/protocol/features/agent/models/agent_application_request.dart'
    as _ikme5tsz;
import 'package:learnease_client/src/protocol/features/agent/models/agent_application_result.dart'
    as _i3547o1x;
import 'package:learnease_client/src/protocol/features/agent/models/agent_seat_tier.dart'
    as _i9mj8qr7;
import 'package:learnease_client/src/protocol/features/agent/models/agent_subject_option.dart'
    as _ivjldbjn;
import 'package:learnease_client/src/protocol/features/assessment/models/cycle_progress.dart'
    as _is4pdmas;
import 'package:learnease_client/src/protocol/features/assessment/models/take_home_assign_request.dart'
    as _imhidu30;
import 'package:learnease_client/src/protocol/features/assessment/models/take_home_detail.dart'
    as _i212g5xu;
import 'package:learnease_client/src/protocol/features/assessment/models/take_home_submission.dart'
    as _i54zhhyf;
import 'package:learnease_client/src/protocol/features/auth/models/login_request.dart'
    as _i63plte6;
import 'package:learnease_client/src/protocol/features/auth/models/login_result.dart'
    as _i611kbla;
import 'package:learnease_client/src/protocol/features/auth/models/user_profile.dart'
    as _iw5mu4bn;
import 'package:learnease_client/src/protocol/features/auth/models/user_role.dart'
    as _is8o864c;
import 'package:learnease_client/src/protocol/features/curriculum/models/curriculum_plan.dart'
    as _iuv6chs1;
import 'package:learnease_client/src/protocol/features/curriculum/models/curriculum_track.dart'
    as _islqea6q;
import 'package:learnease_client/src/protocol/features/curriculum/models/topic.dart'
    as _ik5cxquu;
import 'package:learnease_client/src/protocol/features/curriculum/models/topic_node.dart'
    as _ih1mx4yb;
import 'package:learnease_client/src/protocol/features/demo/models/demo_assessment_view.dart'
    as _iqkozsng;
import 'package:learnease_client/src/protocol/features/demo/models/demo_booking.dart'
    as _inlm426p;
import 'package:learnease_client/src/protocol/features/demo/models/demo_slot.dart'
    as _ib9svmfa;
import 'package:learnease_client/src/protocol/features/demo/models/demo_subject.dart'
    as _i9yogtzv;
import 'package:learnease_client/src/protocol/features/demo/models/demo_tutor.dart'
    as _i5xkac21;
import 'package:learnease_client/src/protocol/features/demo/models/demo_ward.dart'
    as _ijkjl1qx;
import 'package:learnease_client/src/protocol/features/enrollment/models/cycle.dart'
    as _i8i6ytqq;
import 'package:learnease_client/src/protocol/features/enrollment/models/enrollment.dart'
    as _i7itae0c;
import 'package:learnease_client/src/protocol/features/enrollment/models/enrollment_list_response.dart'
    as _iu2qnwce;
import 'package:learnease_client/src/protocol/features/enrollment/models/enrollment_offer.dart'
    as _itmlh0yv;
import 'package:learnease_client/src/protocol/features/enrollment/models/reschedule_request.dart'
    as _ihoqd8jd;
import 'package:learnease_client/src/protocol/features/enrollment/models/session_attendance.dart'
    as _isf0q0dc;
import 'package:learnease_client/src/protocol/features/enrollment/models/subject_line.dart'
    as _i3abkvni;
import 'package:learnease_client/src/protocol/features/home/models/class_session.dart'
    as _i7ol5je3;
import 'package:learnease_client/src/protocol/features/home/models/course_list_response.dart'
    as _ibzj14p0;
import 'package:learnease_client/src/protocol/features/home/models/session_list_response.dart'
    as _i3qeh8o7;
import 'package:learnease_client/src/protocol/features/home/models/take_home.dart'
    as _i3b2rg3n;
import 'package:learnease_client/src/protocol/features/home/models/take_home_list_response.dart'
    as _i1daqww7;
import 'package:learnease_client/src/protocol/features/home/models/tutor_student_list_response.dart'
    as _i1o4peqx;
import 'package:learnease_client/src/protocol/features/home/models/wallet.dart'
    as _ia8wbxze;
import 'package:learnease_client/src/protocol/features/kyc/models/bank_details.dart'
    as _i8c4yi5c;
import 'package:learnease_client/src/protocol/features/kyc/models/compliance_log_entry.dart'
    as _ixwrttk4;
import 'package:learnease_client/src/protocol/features/kyc/models/kyc_submission.dart'
    as _ize44m1m;
import 'package:learnease_client/src/protocol/features/ledger/models/ledger_entry.dart'
    as _i95uah3b;
import 'package:learnease_client/src/protocol/features/ledger/models/ledger_summary.dart'
    as _ioro57hf;
import 'package:learnease_client/src/protocol/features/live/models/live_chat_message.dart'
    as _igdmm618;
import 'package:learnease_client/src/protocol/features/live/models/live_chat_request.dart'
    as _iww0zyc6;
import 'package:learnease_client/src/protocol/features/live/models/live_join_request.dart'
    as _imasz1yf;
import 'package:learnease_client/src/protocol/features/live/models/live_participant.dart'
    as _im2e4pv5;
import 'package:learnease_client/src/protocol/features/live/models/live_session_info.dart'
    as _i8xbetcq;
import 'package:learnease_client/src/protocol/features/live/models/live_session_token.dart'
    as _itxt62m3;
import 'package:learnease_client/src/protocol/features/notification/models/notification_log_entry.dart'
    as _i947fgr1;
import 'package:learnease_client/src/protocol/features/notification/models/notification_preference.dart'
    as _i3sexa07;
import 'package:learnease_client/src/protocol/features/rating/models/rating.dart'
    as _ijobd2zu;
import 'package:learnease_client/src/protocol/features/rating/models/rating_summary.dart'
    as _ik7bwwej;
import 'package:learnease_client/src/protocol/features/recording/models/recording.dart'
    as _i2gjr5sb;
import 'package:learnease_client/src/protocol/features/recording/models/recording_list_response.dart'
    as _ixffkm8n;
import 'package:learnease_client/src/protocol/features/recording/models/recording_policy.dart'
    as _irn84drv;
import 'package:learnease_client/src/protocol/features/reporting/models/csv_export.dart'
    as _i8nfgrt1;
import 'package:learnease_client/src/protocol/features/reporting/models/report.dart'
    as _i30nh7ax;
import 'package:learnease_client/src/protocol/features/storage/models/presigned_url_response.dart'
    as _i7zpoz29;
import 'package:learnease_client/src/protocol/features/storage/models/storage_response.dart'
    as _ixzx6ewk;
import 'package:learnease_client/src/protocol/features/tutor/models/tutor_application_request.dart'
    as _i23fx91q;
import 'package:learnease_client/src/protocol/features/tutor/models/tutor_application_result.dart'
    as _iln4cbu1;
import 'package:learnease_client/src/protocol/features/tutor/models/tutor_slot_option.dart'
    as _ix4bn4pt;
import 'package:learnease_client/src/protocol/features/tutor/models/tutor_subject_option.dart'
    as _ianvc5ui;
import 'package:learnease_client/src/protocol/features/tutor_management/models/tutor_application.dart'
    as _ijfczekv;
import 'package:learnease_client/src/protocol/features/tutor_management/models/tutor_earnings_summary.dart'
    as _i7t2hjq5;
import 'package:learnease_client/src/protocol/features/tutor_management/models/tutor_offer.dart'
    as _i902s9sm;
import 'package:learnease_client/src/protocol/features/tutor_management/models/withdrawal_result.dart'
    as _imoiln8u;
import 'package:learnease_client/src/protocol/greetings/greeting.dart'
    as _ieutb3y9;
import 'package:learnease_client/src/protocol/protocol.dart' as _iroxbj0d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Platform settings, users, audit trail, review queue and RBAC grants.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Platform settings (cycle length, demo duration, retention, floors).
  _ida.Future<_ilptsar4.PlatformSettings> getSettings() =>
      caller.callServerEndpoint<_ilptsar4.PlatformSettings>(
        'admin',
        'getSettings',
        {},
      );

  /// Persists platform settings as [actorIdentity].
  _ida.Future<_ilptsar4.PlatformSettings> updateSettings(
    String actorIdentity,
    _ilptsar4.PlatformSettings settings,
  ) => caller.callServerEndpoint<_ilptsar4.PlatformSettings>(
    'admin',
    'updateSettings',
    {
      'actorIdentity': actorIdentity,
      'settings': settings,
    },
  );

  /// Users with optional role/status/search filter + paging.
  _ida.Future<_iaz6hm8v.UserListResponse> listUsers({
    String? role,
    String? status,
    String? search,
    required int pageNo,
    required int pageSize,
  }) => caller.callServerEndpoint<_iaz6hm8v.UserListResponse>(
    'admin',
    'listUsers',
    {
      'role': role,
      'status': status,
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
    },
  );

  /// Freezes or reactivates an account as [actorIdentity].
  _ida.Future<_ij25r8b0.ManagedUser> setUserStatus(
    String actorIdentity,
    String identity,
    _if8t6azg.UserStatus status,
  ) => caller.callServerEndpoint<_ij25r8b0.ManagedUser>(
    'admin',
    'setUserStatus',
    {
      'actorIdentity': actorIdentity,
      'identity': identity,
      'status': status,
    },
  );

  /// Audit trail, newest first.
  _ida.Future<List<_ilq1gd7n.AuditLogEntry>> listAuditLog({
    String? actorIdentity,
    String? action,
    required int limit,
  }) => caller.callServerEndpoint<List<_ilq1gd7n.AuditLogEntry>>(
    'admin',
    'listAuditLog',
    {
      'actorIdentity': actorIdentity,
      'action': action,
      'limit': limit,
    },
  );

  /// Records one audit trail entry (e.g. denied house-figure access).
  _ida.Future<_ilq1gd7n.AuditLogEntry> recordAudit(
    String actorIdentity,
    _is8o864c.UserRole actorRole,
    String action, {
    String? targetType,
    String? targetId,
    String? detail,
  }) => caller.callServerEndpoint<_ilq1gd7n.AuditLogEntry>(
    'admin',
    'recordAudit',
    {
      'actorIdentity': actorIdentity,
      'actorRole': actorRole,
      'action': action,
      'targetType': targetType,
      'targetId': targetId,
      'detail': detail,
    },
  );

  /// Tutor application review queue, optionally filtered by status.
  _ida.Future<List<_ijfczekv.TutorApplication>> reviewQueue({String? status}) =>
      caller.callServerEndpoint<List<_ijfczekv.TutorApplication>>(
        'admin',
        'reviewQueue',
        {'status': status},
      );

  /// Approves a tutor application as [actorIdentity].
  _ida.Future<_ijfczekv.TutorApplication> approveApplication(
    String actorIdentity,
    String id,
  ) => caller.callServerEndpoint<_ijfczekv.TutorApplication>(
    'admin',
    'approveApplication',
    {
      'actorIdentity': actorIdentity,
      'id': id,
    },
  );

  /// Rejects a tutor application as [actorIdentity].
  _ida.Future<_ijfczekv.TutorApplication> rejectApplication(
    String actorIdentity,
    String id,
  ) => caller.callServerEndpoint<_ijfczekv.TutorApplication>(
    'admin',
    'rejectApplication',
    {
      'actorIdentity': actorIdentity,
      'id': id,
    },
  );

  /// Scoped grants for one agent's sub-agents.
  _ida.Future<List<_in48tofw.SubAgentGrant>> listSubAgents(String agentId) =>
      caller.callServerEndpoint<List<_in48tofw.SubAgentGrant>>(
        'admin',
        'listSubAgents',
        {'agentId': agentId},
      );

  /// Grants (or replaces) a sub-agent's scoped permissions.
  _ida.Future<_in48tofw.SubAgentGrant> grantSubAgent(
    String actorIdentity,
    _in48tofw.SubAgentGrant grant,
  ) => caller.callServerEndpoint<_in48tofw.SubAgentGrant>(
    'admin',
    'grantSubAgent',
    {
      'actorIdentity': actorIdentity,
      'grant': grant,
    },
  );

  /// Checks a sub-agent discount against their cap (blocked + routed if over).
  _ida.Future<_iwfdycqj.DiscountDecision> evaluateDiscount(
    String agentId,
    String subAgentIdentity,
    double discountPct,
  ) => caller.callServerEndpoint<_iwfdycqj.DiscountDecision>(
    'admin',
    'evaluateDiscount',
    {
      'agentId': agentId,
      'subAgentIdentity': subAgentIdentity,
      'discountPct': discountPct,
    },
  );
}

/// Agent join flow: subjects, seat tiers, application submission.
/// {@category Endpoint}
class EndpointAgent extends _isc.EndpointRef {
  EndpointAgent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'agent';

  /// Subjects an agent can offer.
  _ida.Future<List<_ivjldbjn.AgentSubjectOption>> listSubjects() =>
      caller.callServerEndpoint<List<_ivjldbjn.AgentSubjectOption>>(
        'agent',
        'listSubjects',
        {},
      );

  /// Seat tiers with pricing and limits.
  _ida.Future<List<_i9mj8qr7.AgentSeatTier>> listTiers() =>
      caller.callServerEndpoint<List<_i9mj8qr7.AgentSeatTier>>(
        'agent',
        'listTiers',
        {},
      );

  /// Submits an agent application (canned: always succeeds).
  _ida.Future<_i3547o1x.AgentApplicationResult> submitApplication(
    _ikme5tsz.AgentApplicationRequest request,
  ) => caller.callServerEndpoint<_i3547o1x.AgentApplicationResult>(
    'agent',
    'submitApplication',
    {'request': request},
  );
}

/// Take-home work and the cycle progress dashboard.
/// {@category Endpoint}
class EndpointAssessment extends _isc.EndpointRef {
  EndpointAssessment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'assessment';

  /// A take-home with its objective questions and any submission (7.1).
  _ida.Future<_i212g5xu.TakeHomeDetail> getTakeHomeDetail(String takeHomeId) =>
      caller.callServerEndpoint<_i212g5xu.TakeHomeDetail>(
        'assessment',
        'getTakeHomeDetail',
        {'takeHomeId': takeHomeId},
      );

  /// Submits a take-home; objective answers auto-grade, LATE is derived (7.1).
  _ida.Future<_i54zhhyf.TakeHomeSubmission> submitTakeHome(
    String takeHomeId,
    List<int> answers,
    String? uploadRef,
  ) => caller.callServerEndpoint<_i54zhhyf.TakeHomeSubmission>(
    'assessment',
    'submitTakeHome',
    {
      'takeHomeId': takeHomeId,
      'answers': answers,
      'uploadRef': uploadRef,
    },
  );

  /// Tutor grades a theory take-home at their discretion (7.1).
  _ida.Future<_i3b2rg3n.TakeHome> gradeTakeHome(
    String takeHomeId,
    int grade,
    String feedback,
  ) => caller.callServerEndpoint<_i3b2rg3n.TakeHome>(
    'assessment',
    'gradeTakeHome',
    {
      'takeHomeId': takeHomeId,
      'grade': grade,
      'feedback': feedback,
    },
  );

  /// Cycle dashboard: sessions, attendance %, take-home %, grades (7.3).
  _ida.Future<_is4pdmas.CycleProgress> getCycleProgress(String cycleId) =>
      caller.callServerEndpoint<_is4pdmas.CycleProgress>(
        'assessment',
        'getCycleProgress',
        {'cycleId': cycleId},
      );

  /// Take-homes attached to one session (ch.8.1) — in-session handoff tab.
  _ida.Future<List<_i3b2rg3n.TakeHome>> listSessionTakeHomes(
    String sessionId,
  ) => caller.callServerEndpoint<List<_i3b2rg3n.TakeHome>>(
    'assessment',
    'listSessionTakeHomes',
    {'sessionId': sessionId},
  );

  /// Tutor assigns a take-home to a session (ch.8.1).
  _ida.Future<_i3b2rg3n.TakeHome> assignTakeHome(
    _imhidu30.TakeHomeAssignRequest request,
  ) => caller.callServerEndpoint<_i3b2rg3n.TakeHome>(
    'assessment',
    'assignTakeHome',
    {'request': request},
  );
}

/// {@category Endpoint}
class EndpointAuthentication extends _isc.EndpointRef {
  EndpointAuthentication(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authentication';

  _ida.Future<_i611kbla.LoginResult> authenticate(
    _i63plte6.LoginRequest request,
  ) => caller.callServerEndpoint<_i611kbla.LoginResult>(
    'authentication',
    'authenticate',
    {'request': request},
  );

  /// The profile for the bearer of [token].
  _ida.Future<_iw5mu4bn.UserProfile> getProfile(String token) =>
      caller.callServerEndpoint<_iw5mu4bn.UserProfile>(
        'authentication',
        'getProfile',
        {'token': token},
      );
}

/// Curriculum endpoint (POC ch.11).
/// {@category Endpoint}
class EndpointCurriculum extends _isc.EndpointRef {
  EndpointCurriculum(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'curriculum';

  /// Available subjects for a given track.
  _ida.Future<List<String>> getSubjects(_islqea6q.CurriculumTrack track) =>
      caller.callServerEndpoint<List<String>>(
        'curriculum',
        'getSubjects',
        {'track': track},
      );

  /// All topics for a subject and track, flat list.
  _ida.Future<List<_ik5cxquu.Topic>> getTopics(
    String subjectCode,
    _islqea6q.CurriculumTrack track,
  ) => caller.callServerEndpoint<List<_ik5cxquu.Topic>>(
    'curriculum',
    'getTopics',
    {
      'subjectCode': subjectCode,
      'track': track,
    },
  );

  /// Hierarchical topic tree for a subject and track.
  _ida.Future<List<_ih1mx4yb.TopicNode>> getTopicTree(
    String subjectCode,
    _islqea6q.CurriculumTrack track,
  ) => caller.callServerEndpoint<List<_ih1mx4yb.TopicNode>>(
    'curriculum',
    'getTopicTree',
    {
      'subjectCode': subjectCode,
      'track': track,
    },
  );

  /// Get a curriculum plan by cycle + subject line.
  _ida.Future<_iuv6chs1.CurriculumPlan?> getPlan(
    String cycleId,
    String subjectLineId,
  ) => caller.callServerEndpoint<_iuv6chs1.CurriculumPlan?>(
    'curriculum',
    'getPlan',
    {
      'cycleId': cycleId,
      'subjectLineId': subjectLineId,
    },
  );

  /// Create or replace a curriculum plan for a subject line.
  _ida.Future<_iuv6chs1.CurriculumPlan> createPlan(
    String cycleId,
    String subjectLineId,
    String subjectCode,
    _islqea6q.CurriculumTrack track,
    List<String> topicIds,
    Map<int, String> sessionTopicMap,
  ) => caller.callServerEndpoint<_iuv6chs1.CurriculumPlan>(
    'curriculum',
    'createPlan',
    {
      'cycleId': cycleId,
      'subjectLineId': subjectLineId,
      'subjectCode': subjectCode,
      'track': track,
      'topicIds': topicIds,
      'sessionTopicMap': _iroxbj0d.Protocol().mapContainerToJson(
        sessionTopicMap,
      ),
    },
  );
}

/// Step-1 demo funnel (free per-subject demos, tutor matching, booking).
/// {@category Endpoint}
class EndpointDemo extends _isc.EndpointRef {
  EndpointDemo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'demo';

  /// Subjects offered for free demos (catalog stub).
  _ida.Future<List<_i9yogtzv.DemoSubject>> listSubjects() =>
      caller.callServerEndpoint<List<_i9yogtzv.DemoSubject>>(
        'demo',
        'listSubjects',
        {},
      );

  /// The signed-in parent's children (stub identity: Adaeze + 2 wards).
  _ida.Future<List<_ijkjl1qx.DemoWard>> myWards() =>
      caller.callServerEndpoint<List<_ijkjl1qx.DemoWard>>(
        'demo',
        'myWards',
        {},
      );

  /// Ranked tutor candidates for [subjectCode] (transparent boring ranking).
  _ida.Future<List<_i5xkac21.DemoTutor>> rankTutors(String subjectCode) =>
      caller.callServerEndpoint<List<_i5xkac21.DemoTutor>>(
        'demo',
        'rankTutors',
        {'subjectCode': subjectCode},
      );

  /// Bookable slots for [tutorId] (tutor weekly availability stub).
  _ida.Future<List<_ib9svmfa.DemoSlot>> tutorSlots(String tutorId) =>
      caller.callServerEndpoint<List<_ib9svmfa.DemoSlot>>(
        'demo',
        'tutorSlots',
        {'tutorId': tutorId},
      );

  /// Confirms a demo booking (canned: always succeeds, owned by house agent).
  _ida.Future<_inlm426p.DemoBooking> requestDemo(
    String wardId,
    String subjectCode,
    String tutorId,
    String slotId,
  ) => caller.callServerEndpoint<_inlm426p.DemoBooking>(
    'demo',
    'requestDemo',
    {
      'wardId': wardId,
      'subjectCode': subjectCode,
      'tutorId': tutorId,
      'slotId': slotId,
    },
  );

  /// Parent-visible post-demo outcome (strengths only, Q9).
  _ida.Future<_iqkozsng.DemoAssessmentView> demoResult(String bookingId) =>
      caller.callServerEndpoint<_iqkozsng.DemoAssessmentView>(
        'demo',
        'demoResult',
        {'bookingId': bookingId},
      );
}

/// Cycles, subject lines, enrollments, offers, reschedules, retakes.
/// {@category Endpoint}
class EndpointEnrollment extends _isc.EndpointRef {
  EndpointEnrollment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'enrollment';

  /// Agent console: enrollments with optional status filter/search/paging.
  _ida.Future<_iu2qnwce.EnrollmentListResponse> listEnrollments({
    String? status,
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_iu2qnwce.EnrollmentListResponse>(
    'enrollment',
    'listEnrollments',
    {
      'status': status,
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );

  /// A single enrollment by id.
  _ida.Future<_i7itae0c.Enrollment> getEnrollment(String id) =>
      caller.callServerEndpoint<_i7itae0c.Enrollment>(
        'enrollment',
        'getEnrollment',
        {'id': id},
      );

  /// All cycles for one child (parent/student view).
  _ida.Future<List<_i8i6ytqq.Cycle>> listChildCycles(String childId) =>
      caller.callServerEndpoint<List<_i8i6ytqq.Cycle>>(
        'enrollment',
        'listChildCycles',
        {'childId': childId},
      );

  /// A single cycle by id.
  _ida.Future<_i8i6ytqq.Cycle> getCycle(String id) =>
      caller.callServerEndpoint<_i8i6ytqq.Cycle>(
        'enrollment',
        'getCycle',
        {'id': id},
      );

  /// The Step-3 offer a parent is being asked to accept.
  _ida.Future<_itmlh0yv.EnrollmentOffer> getOffer(String offerId) =>
      caller.callServerEndpoint<_itmlh0yv.EnrollmentOffer>(
        'enrollment',
        'getOffer',
        {'offerId': offerId},
      );

  /// Accepts [offerId] and creates the active enrollment + cycle (ch.4.3).
  _ida.Future<_i7itae0c.Enrollment> acceptOffer(String offerId) =>
      caller.callServerEndpoint<_i7itae0c.Enrollment>(
        'enrollment',
        'acceptOffer',
        {'offerId': offerId},
      );

  /// Adds a subject line, or throws [CycleLockedException] when locked (ch.4.4).
  _ida.Future<_i8i6ytqq.Cycle> attemptAddSubject(
    String cycleId,
    String subject,
  ) => caller.callServerEndpoint<_i8i6ytqq.Cycle>(
    'enrollment',
    'attemptAddSubject',
    {
      'cycleId': cycleId,
      'subject': subject,
    },
  );

  /// Requests a reschedule for agent approval (ch.4.5).
  _ida.Future<_ihoqd8jd.RescheduleRequest> requestReschedule(
    _ihoqd8jd.RescheduleRequest request,
  ) => caller.callServerEndpoint<_ihoqd8jd.RescheduleRequest>(
    'enrollment',
    'requestReschedule',
    {'request': request},
  );

  /// Approves a pending reschedule (ch.4.5).
  _ida.Future<_ihoqd8jd.RescheduleRequest> approveReschedule(
    String requestId,
  ) => caller.callServerEndpoint<_ihoqd8jd.RescheduleRequest>(
    'enrollment',
    'approveReschedule',
    {'requestId': requestId},
  );

  /// Offers a free retake of a completed cycle (ch.4.7).
  _ida.Future<_i8i6ytqq.Cycle> requestRetake(String cycleId) =>
      caller.callServerEndpoint<_i8i6ytqq.Cycle>(
        'enrollment',
        'requestRetake',
        {'cycleId': cycleId},
      );

  /// Approves the retake: clones the cycle into a fresh active cycle (ch.4.7).
  _ida.Future<_i8i6ytqq.Cycle> approveRetake(String cycleId) =>
      caller.callServerEndpoint<_i8i6ytqq.Cycle>(
        'enrollment',
        'approveRetake',
        {'cycleId': cycleId},
      );

  /// Completes a cycle (ch.4.8).
  _ida.Future<_i8i6ytqq.Cycle> completeCycle(String cycleId) =>
      caller.callServerEndpoint<_i8i6ytqq.Cycle>(
        'enrollment',
        'completeCycle',
        {'cycleId': cycleId},
      );

  /// Attendance records for a cycle (ch.4.6).
  _ida.Future<List<_isf0q0dc.SessionAttendance>> listAttendance(
    String cycleId,
  ) => caller.callServerEndpoint<List<_isf0q0dc.SessionAttendance>>(
    'enrollment',
    'listAttendance',
    {'cycleId': cycleId},
  );
}

/// Homepage data endpoint: thin delegation layer over [IHomeService].
/// {@category Endpoint}
class EndpointHome extends _isc.EndpointRef {
  EndpointHome(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'home';

  _ida.Future<List<_i7ol5je3.ClassSession>> studentSessions() =>
      caller.callServerEndpoint<List<_i7ol5je3.ClassSession>>(
        'home',
        'studentSessions',
        {},
      );

  _ida.Future<List<_i7ol5je3.ClassSession>> tutorSessions() =>
      caller.callServerEndpoint<List<_i7ol5je3.ClassSession>>(
        'home',
        'tutorSessions',
        {},
      );

  _ida.Future<List<_i3b2rg3n.TakeHome>> studentTakeHomes() =>
      caller.callServerEndpoint<List<_i3b2rg3n.TakeHome>>(
        'home',
        'studentTakeHomes',
        {},
      );

  _ida.Future<List<_i3b2rg3n.TakeHome>> tutorTakeHomes() =>
      caller.callServerEndpoint<List<_i3b2rg3n.TakeHome>>(
        'home',
        'tutorTakeHomes',
        {},
      );

  _ida.Future<_ia8wbxze.Wallet> studentWallet() =>
      caller.callServerEndpoint<_ia8wbxze.Wallet>(
        'home',
        'studentWallet',
        {},
      );

  _ida.Future<_ia8wbxze.Wallet> tutorWallet() =>
      caller.callServerEndpoint<_ia8wbxze.Wallet>(
        'home',
        'tutorWallet',
        {},
      );

  _ida.Future<_ibzj14p0.CourseListResponse> getStudentCourses({
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_ibzj14p0.CourseListResponse>(
    'home',
    'getStudentCourses',
    {
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );

  _ida.Future<_i1daqww7.TakeHomeListResponse> getStudentTakeHomes({
    String? status,
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_i1daqww7.TakeHomeListResponse>(
    'home',
    'getStudentTakeHomes',
    {
      'status': status,
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );

  _ida.Future<_i3qeh8o7.SessionListResponse> getStudentSessions({
    String? status,
    String? day,
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_i3qeh8o7.SessionListResponse>(
    'home',
    'getStudentSessions',
    {
      'status': status,
      'day': day,
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );

  _ida.Future<_i1o4peqx.TutorStudentListResponse> getTutorStudents({
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_i1o4peqx.TutorStudentListResponse>(
    'home',
    'getTutorStudents',
    {
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );

  _ida.Future<_i1o4peqx.TutorStudentListResponse> getAgentTutors({
    String? search,
    required int pageNo,
    required int pageSize,
    required String orderBy,
    required bool ascending,
  }) => caller.callServerEndpoint<_i1o4peqx.TutorStudentListResponse>(
    'home',
    'getAgentTutors',
    {
      'search': search,
      'pageNo': pageNo,
      'pageSize': pageSize,
      'orderBy': orderBy,
      'ascending': ascending,
    },
  );
}

/// KYC pipeline endpoint (POC ch.14.1).
///
/// Handles document submission, vendor verification stub, bank capture
/// with name-match, and compliance log reads.
/// {@category Endpoint}
class EndpointKyc extends _isc.EndpointRef {
  EndpointKyc(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'kyc';

  /// Submit KYC documents (ID + selfie).
  _ida.Future<_ize44m1m.KycSubmission> submitKyc(
    String userId,
    _is8o864c.UserRole role,
    String documentType,
    String documentUrl,
    String selfieUrl,
  ) => caller.callServerEndpoint<_ize44m1m.KycSubmission>(
    'kyc',
    'submitKyc',
    {
      'userId': userId,
      'role': role,
      'documentType': documentType,
      'documentUrl': documentUrl,
      'selfieUrl': selfieUrl,
    },
  );

  /// Check KYC status for a user.
  _ida.Future<_ize44m1m.KycSubmission?> getStatus(String userId) =>
      caller.callServerEndpoint<_ize44m1m.KycSubmission?>(
        'kyc',
        'getStatus',
        {'userId': userId},
      );

  /// Simulate vendor verification (POC stub).
  _ida.Future<_ize44m1m.KycSubmission> verifyKyc(
    String submissionId,
    bool passed, {
    String? vendorRef,
  }) => caller.callServerEndpoint<_ize44m1m.KycSubmission>(
    'kyc',
    'verifyKyc',
    {
      'submissionId': submissionId,
      'passed': passed,
      'vendorRef': vendorRef,
    },
  );

  /// Capture bank details with name-match validation.
  _ida.Future<_i8c4yi5c.BankDetails> captureBank(
    String userId,
    String bankName,
    String accountNumber,
    String holderName,
    String verifiedFullName,
  ) => caller.callServerEndpoint<_i8c4yi5c.BankDetails>(
    'kyc',
    'captureBank',
    {
      'userId': userId,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'holderName': holderName,
      'verifiedFullName': verifiedFullName,
    },
  );

  /// Get bank details for a user.
  _ida.Future<_i8c4yi5c.BankDetails?> getBankDetails(String userId) =>
      caller.callServerEndpoint<_i8c4yi5c.BankDetails?>(
        'kyc',
        'getBankDetails',
        {'userId': userId},
      );

  /// Check if KYC is valid (not expired).
  _ida.Future<bool> isKycValid(String userId) =>
      caller.callServerEndpoint<bool>(
        'kyc',
        'isKycValid',
        {'userId': userId},
      );

  /// Read compliance log entries.
  _ida.Future<List<_ixwrttk4.ComplianceLogEntry>> complianceLog({
    String? userId,
    required int limit,
  }) => caller.callServerEndpoint<List<_ixwrttk4.ComplianceLogEntry>>(
    'kyc',
    'complianceLog',
    {
      'userId': userId,
      'limit': limit,
    },
  );
}

/// Ledger dashboard + money movements.
/// {@category Endpoint}
class EndpointLedger extends _isc.EndpointRef {
  EndpointLedger(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ledger';

  /// Projected balances plus the most recent entries (newest first).
  _ida.Future<_ioro57hf.LedgerSummary> summary({required int limit}) =>
      caller.callServerEndpoint<_ioro57hf.LedgerSummary>(
        'ledger',
        'summary',
        {'limit': limit},
      );

  /// Gateway top-up: external → account.
  _ida.Future<_i95uah3b.LedgerEntry> topUp(
    String accountId,
    double amount,
  ) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'topUp',
    {
      'accountId': accountId,
      'amount': amount,
    },
  );

  /// Generic double-entry movement between two accounts.
  _ida.Future<_i95uah3b.LedgerEntry> transfer(
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  }) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'transfer',
    {
      'fromAccountId': fromAccountId,
      'toAccountId': toAccountId,
      'amount': amount,
      'description': description,
      'sourceTag': sourceTag,
    },
  );

  /// Cycle fee: parent wallet → agent wallet (ch.4.3).
  _ida.Future<_i95uah3b.LedgerEntry> chargeCycleFee(
    String parentAccountId,
    String agentAccountId,
    double amount,
  ) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'chargeCycleFee',
    {
      'parentAccountId': parentAccountId,
      'agentAccountId': agentAccountId,
      'amount': amount,
    },
  );

  /// Per-session tutor accrual: agent wallet → tutor wallet (PND, ch.5.4).
  _ida.Future<_i95uah3b.LedgerEntry> postTutorEarning(
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  ) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'postTutorEarning',
    {
      'agentAccountId': agentAccountId,
      'tutorAccountId': tutorAccountId,
      'amount': amount,
      'sessionId': sessionId,
    },
  );

  /// Seat subscription: agent wallet → platform `saas` (ch.9.1).
  _ida.Future<_i95uah3b.LedgerEntry> chargeSeat(
    String agentAccountId,
    String tier,
    double amount,
  ) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'chargeSeat',
    {
      'agentAccountId': agentAccountId,
      'tier': tier,
      'amount': amount,
    },
  );

  /// Withdrawal: tutor wallet → external (ch.8.3).
  _ida.Future<_i95uah3b.LedgerEntry> withdraw(
    String tutorAccountId,
    double amount,
  ) => caller.callServerEndpoint<_i95uah3b.LedgerEntry>(
    'ledger',
    'withdraw',
    {
      'tutorAccountId': tutorAccountId,
      'amount': amount,
    },
  );
}

/// Live classroom session data: tokens, roster and session info.
/// {@category Endpoint}
class EndpointLive extends _isc.EndpointRef {
  EndpointLive(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'live';

  /// Mints a join token for a live session room.
  ///
  /// The returned token/url are consumed by `LiveKitRoomAdapter` on the Flutter
  /// side. [request] carries the opaque identity, display name and role.
  _ida.Future<_itxt62m3.LiveSessionToken> sessionToken(
    _imasz1yf.LiveJoinRequest request,
  ) => caller.callServerEndpoint<_itxt62m3.LiveSessionToken>(
    'live',
    'sessionToken',
    {'request': request},
  );

  /// Roster for a live session room (POC: canned tutor + student).
  _ida.Future<List<_im2e4pv5.LiveParticipant>> participants(String sessionId) =>
      caller.callServerEndpoint<List<_im2e4pv5.LiveParticipant>>(
        'live',
        'participants',
        {'sessionId': sessionId},
      );

  /// Session info for the room header (POC: canned subject/topic).
  _ida.Future<_i8xbetcq.LiveSessionInfo> sessionInfo(String sessionId) =>
      caller.callServerEndpoint<_i8xbetcq.LiveSessionInfo>(
        'live',
        'sessionInfo',
        {'sessionId': sessionId},
      );

  /// Tutor-only: mute a remote participant's microphone.
  _ida.Future<bool> muteParticipant(
    String roomName,
    String identity,
  ) => caller.callServerEndpoint<bool>(
    'live',
    'muteParticipant',
    {
      'roomName': roomName,
      'identity': identity,
    },
  );

  /// Tutor-only: remove a remote participant from the room.
  _ida.Future<bool> removeParticipant(
    String roomName,
    String identity,
  ) => caller.callServerEndpoint<bool>(
    'live',
    'removeParticipant',
    {
      'roomName': roomName,
      'identity': identity,
    },
  );

  /// Logs a drop-in observer join/leave and announces it in the room (6.5).
  ///
  /// Always visible + timestamp-logged; covert observation is never built.
  _ida.Future<bool> noteObserverEvent(
    String sessionId,
    String displayName,
    bool joined,
  ) => caller.callServerEndpoint<bool>(
    'live',
    'noteObserverEvent',
    {
      'sessionId': sessionId,
      'displayName': displayName,
      'joined': joined,
    },
  );

  /// Room chat history, oldest first (POC ch.6.3).
  _ida.Future<List<_igdmm618.LiveChatMessage>> listChatMessages(
    String sessionId,
  ) => caller.callServerEndpoint<List<_igdmm618.LiveChatMessage>>(
    'live',
    'listChatMessages',
    {'sessionId': sessionId},
  );

  /// Post a chat message into the room (POC ch.6.3).
  _ida.Future<_igdmm618.LiveChatMessage> sendChatMessage(
    _iww0zyc6.LiveChatRequest request,
  ) => caller.callServerEndpoint<_igdmm618.LiveChatMessage>(
    'live',
    'sendChatMessage',
    {'request': request},
  );
}

/// Preferences, sending, and the delivery log.
/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  /// Preferences for [identity], seeded with the settings-page defaults.
  _ida.Future<_i3sexa07.NotificationPreference> getPreferences(
    String identity,
  ) => caller.callServerEndpoint<_i3sexa07.NotificationPreference>(
    'notification',
    'getPreferences',
    {'identity': identity},
  );

  /// Persists channel preferences for [identity].
  _ida.Future<_i3sexa07.NotificationPreference> setPreferences(
    _i3sexa07.NotificationPreference preference,
  ) => caller.callServerEndpoint<_i3sexa07.NotificationPreference>(
    'notification',
    'setPreferences',
    {'preference': preference},
  );

  /// Sends [event] and records every channel attempt.
  _ida.Future<List<_i947fgr1.NotificationLogEntry>> send(
    String event,
    String recipientIdentity,
    String title,
    String body, {
    required bool transactional,
    required bool critical,
  }) => caller.callServerEndpoint<List<_i947fgr1.NotificationLogEntry>>(
    'notification',
    'send',
    {
      'event': event,
      'recipientIdentity': recipientIdentity,
      'title': title,
      'body': body,
      'transactional': transactional,
      'critical': critical,
    },
  );

  /// Delivery log for [identity], newest first.
  _ida.Future<List<_i947fgr1.NotificationLogEntry>> log(
    String identity, {
    required int limit,
  }) => caller.callServerEndpoint<List<_i947fgr1.NotificationLogEntry>>(
    'notification',
    'log',
    {
      'identity': identity,
      'limit': limit,
    },
  );
}

/// Class and cycle ratings: submit + aggregates (raters hidden).
/// {@category Endpoint}
class EndpointRating extends _isc.EndpointRef {
  EndpointRating(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rating';

  /// Records a class or cycle rating.
  _ida.Future<_ijobd2zu.Rating> submitRating(_ijobd2zu.Rating rating) =>
      caller.callServerEndpoint<_ijobd2zu.Rating>(
        'rating',
        'submitRating',
        {'rating': rating},
      );

  /// Aggregate of a tutor's ratings (feeds assignment ranking).
  _ida.Future<_ik7bwwej.RatingSummary> getTutorRatings(String tutorId) =>
      caller.callServerEndpoint<_ik7bwwej.RatingSummary>(
        'rating',
        'getTutorRatings',
        {'tutorId': tutorId},
      );

  /// Aggregate of ratings for one class session.
  _ida.Future<_ik7bwwej.RatingSummary> getClassRatings(String sessionId) =>
      caller.callServerEndpoint<_ik7bwwej.RatingSummary>(
        'rating',
        'getClassRatings',
        {'sessionId': sessionId},
      );
}

/// Recordings: list/get plus the mock record > process > replay transitions.
/// {@category Endpoint}
class EndpointRecording extends _isc.EndpointRef {
  EndpointRecording(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recording';

  /// Platform-configured retention in days (30 demo / 90 cycle).
  _ida.Future<_irn84drv.RecordingPolicy> retentionPolicy() =>
      caller.callServerEndpoint<_irn84drv.RecordingPolicy>(
        'recording',
        'retentionPolicy',
        {},
      );

  /// Recordings with optional session/status filter + paging.
  _ida.Future<_ixffkm8n.RecordingListResponse> listRecordings({
    String? sessionId,
    String? status,
    required int pageNo,
    required int pageSize,
  }) => caller.callServerEndpoint<_ixffkm8n.RecordingListResponse>(
    'recording',
    'listRecordings',
    {
      'sessionId': sessionId,
      'status': status,
      'pageNo': pageNo,
      'pageSize': pageSize,
    },
  );

  /// A single recording by id.
  _ida.Future<_i2gjr5sb.Recording> getRecording(String id) =>
      caller.callServerEndpoint<_i2gjr5sb.Recording>(
        'recording',
        'getRecording',
        {'id': id},
      );

  /// Starts recording a live session (egress stubbed).
  _ida.Future<_i2gjr5sb.Recording> startRecording(String sessionId) =>
      caller.callServerEndpoint<_i2gjr5sb.Recording>(
        'recording',
        'startRecording',
        {'sessionId': sessionId},
      );

  /// Stops the capture; the recording moves to `processing`.
  _ida.Future<_i2gjr5sb.Recording> stopRecording(String sessionId) =>
      caller.callServerEndpoint<_i2gjr5sb.Recording>(
        'recording',
        'stopRecording',
        {'sessionId': sessionId},
      );

  /// Runs the processing job; on success the replay URL lands.
  _ida.Future<_i2gjr5sb.Recording> processRecording(String sessionId) =>
      caller.callServerEndpoint<_i2gjr5sb.Recording>(
        'recording',
        'processRecording',
        {'sessionId': sessionId},
      );
}

/// Unified role report + CSV export.
/// {@category Endpoint}
class EndpointReporting extends _isc.EndpointRef {
  EndpointReporting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reporting';

  /// Returns a [Report] for the given [role] and [id].
  /// Only the fields relevant to the role are populated.
  _ida.Future<_i30nh7ax.Report> getReport(
    _is8o864c.UserRole role,
    String id, {
    _is8o864c.UserRole? requesterRole,
    String? requesterIdentity,
  }) => caller.callServerEndpoint<_i30nh7ax.Report>(
    'reporting',
    'getReport',
    {
      'role': role,
      'id': id,
      'requesterRole': requesterRole,
      'requesterIdentity': requesterIdentity,
    },
  );

  /// CSV download for a role report (role: tutor/agent/platform/parent).
  _ida.Future<_i8nfgrt1.CsvExport> exportCsv(
    String role,
    String id,
  ) => caller.callServerEndpoint<_i8nfgrt1.CsvExport>(
    'reporting',
    'exportCsv',
    {
      'role': role,
      'id': id,
    },
  );
}

/// RPC Endpoint for file storage operations.
/// Supports upload via server-side put or direct client-side presigned URLs.
/// {@category Endpoint}
class EndpointStorage extends _isc.EndpointRef {
  EndpointStorage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'storage';

  /// Uploads a file to the configured storage provider and returns
  /// both the internal path and the public-facing URL.
  _ida.Future<_ixzx6ewk.StorageResponse> uploadFile(
    String fileName,
    _idt.ByteData bytes, {
    String? folder,
    String? contentType,
  }) => caller.callServerEndpoint<_ixzx6ewk.StorageResponse>(
    'storage',
    'uploadFile',
    {
      'fileName': fileName,
      'bytes': bytes,
      'folder': folder,
      'contentType': contentType,
    },
  );

  /// Returns a public URL for a given storage path.
  _ida.Future<String> getPublicUrl(String path) =>
      caller.callServerEndpoint<String>(
        'storage',
        'getPublicUrl',
        {'path': path},
      );

  /// Deletes a file from storage by its path key.
  _ida.Future<bool> deleteFile(String path) => caller.callServerEndpoint<bool>(
    'storage',
    'deleteFile',
    {'path': path},
  );

  /// Batch uploads files by key, returning key → url mapping.
  _ida.Future<Map<String, String>> uploadFiles(
    Map<String, _idt.ByteData> files, {
    String? folder,
  }) => caller.callServerEndpoint<Map<String, String>>(
    'storage',
    'uploadFiles',
    {
      'files': files,
      'folder': folder,
    },
  );

  /// Returns presigned URLs for direct client-side uploads.
  _ida.Future<Map<String, _i7zpoz29.PresignedUrlResponse>> getUploadUrls(
    List<String> fileNames, {
    String? folder,
  }) => caller.callServerEndpoint<Map<String, _i7zpoz29.PresignedUrlResponse>>(
    'storage',
    'getUploadUrls',
    {
      'fileNames': fileNames,
      'folder': folder,
    },
  );
}

/// Tutor join flow: subjects, availability, application submission.
/// {@category Endpoint}
class EndpointTutor extends _isc.EndpointRef {
  EndpointTutor(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tutor';

  /// Subjects a tutor can sign up to teach.
  _ida.Future<List<_ianvc5ui.TutorSubjectOption>> listSubjects() =>
      caller.callServerEndpoint<List<_ianvc5ui.TutorSubjectOption>>(
        'tutor',
        'listSubjects',
        {},
      );

  /// Weekly time slots a tutor can mark as available.
  _ida.Future<List<_ix4bn4pt.TutorSlotOption>> listSlots() =>
      caller.callServerEndpoint<List<_ix4bn4pt.TutorSlotOption>>(
        'tutor',
        'listSlots',
        {},
      );

  /// Submits a tutor application (canned: always succeeds).
  _ida.Future<_iln4cbu1.TutorApplicationResult> submitApplication(
    _i23fx91q.TutorApplicationRequest request,
  ) => caller.callServerEndpoint<_iln4cbu1.TutorApplicationResult>(
    'tutor',
    'submitApplication',
    {'request': request},
  );
}

/// Approval queue, assignment offers, PND earnings and replacement.
/// {@category Endpoint}
class EndpointTutorManagement extends _isc.EndpointRef {
  EndpointTutorManagement(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tutorManagement';

  /// Agent approval queue: tutor applications, optionally filtered by status.
  _ida.Future<List<_ijfczekv.TutorApplication>> listApplications({
    String? status,
  }) => caller.callServerEndpoint<List<_ijfczekv.TutorApplication>>(
    'tutorManagement',
    'listApplications',
    {'status': status},
  );

  /// Approves an application; demo-eligible only when KYC has passed (5.1).
  _ida.Future<_ijfczekv.TutorApplication> approveApplication(String id) =>
      caller.callServerEndpoint<_ijfczekv.TutorApplication>(
        'tutorManagement',
        'approveApplication',
        {'id': id},
      );

  /// Rejects an application (5.1).
  _ida.Future<_ijfczekv.TutorApplication> rejectApplication(String id) =>
      caller.callServerEndpoint<_ijfczekv.TutorApplication>(
        'tutorManagement',
        'rejectApplication',
        {'id': id},
      );

  /// A tutor's pending assignment offers (5.2/5.3).
  _ida.Future<List<_i902s9sm.TutorOffer>> listOffers(String tutorId) =>
      caller.callServerEndpoint<List<_i902s9sm.TutorOffer>>(
        'tutorManagement',
        'listOffers',
        {'tutorId': tutorId},
      );

  /// Accepts an assignment offer (first-accepted wins) (5.2).
  _ida.Future<_i902s9sm.TutorOffer> acceptOffer(String offerId) =>
      caller.callServerEndpoint<_i902s9sm.TutorOffer>(
        'tutorManagement',
        'acceptOffer',
        {'offerId': offerId},
      );

  /// Declines an assignment offer (5.2).
  _ida.Future<_i902s9sm.TutorOffer> declineOffer(String offerId) =>
      caller.callServerEndpoint<_i902s9sm.TutorOffer>(
        'tutorManagement',
        'declineOffer',
        {'offerId': offerId},
      );

  /// Tutor earnings: wallet + PND breakdown + per-session accruals (5.4).
  _ida.Future<_i7t2hjq5.TutorEarningsSummary> getEarnings(String tutorId) =>
      caller.callServerEndpoint<_i7t2hjq5.TutorEarningsSummary>(
        'tutorManagement',
        'getEarnings',
        {'tutorId': tutorId},
      );

  /// Requests a withdrawal under the hybrid rules (5.4 / 8.3).
  _ida.Future<_imoiln8u.WithdrawalResult> requestWithdrawal(
    String tutorId,
    double amount,
  ) => caller.callServerEndpoint<_imoiln8u.WithdrawalResult>(
    'tutorManagement',
    'requestWithdrawal',
    {
      'tutorId': tutorId,
      'amount': amount,
    },
  );

  /// Reassigns a subject line to a replacement tutor, preserving history (5.5).
  _ida.Future<_i3abkvni.SubjectLine> reassignTutor(
    String subjectLineId,
    String tutorId,
    String tutorName,
  ) => caller.callServerEndpoint<_i3abkvni.SubjectLine>(
    'tutorManagement',
    'reassignTutor',
    {
      'subjectLineId': subjectLineId,
      'tutorId': tutorId,
      'tutorName': tutorName,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ieutb3y9.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ieutb3y9.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    admin = EndpointAdmin(this);
    agent = EndpointAgent(this);
    assessment = EndpointAssessment(this);
    authentication = EndpointAuthentication(this);
    curriculum = EndpointCurriculum(this);
    demo = EndpointDemo(this);
    enrollment = EndpointEnrollment(this);
    home = EndpointHome(this);
    kyc = EndpointKyc(this);
    ledger = EndpointLedger(this);
    live = EndpointLive(this);
    notification = EndpointNotification(this);
    rating = EndpointRating(this);
    recording = EndpointRecording(this);
    reporting = EndpointReporting(this);
    storage = EndpointStorage(this);
    tutor = EndpointTutor(this);
    tutorManagement = EndpointTutorManagement(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointAdmin admin;

  late final EndpointAgent agent;

  late final EndpointAssessment assessment;

  late final EndpointAuthentication authentication;

  late final EndpointCurriculum curriculum;

  late final EndpointDemo demo;

  late final EndpointEnrollment enrollment;

  late final EndpointHome home;

  late final EndpointKyc kyc;

  late final EndpointLedger ledger;

  late final EndpointLive live;

  late final EndpointNotification notification;

  late final EndpointRating rating;

  late final EndpointRecording recording;

  late final EndpointReporting reporting;

  late final EndpointStorage storage;

  late final EndpointTutor tutor;

  late final EndpointTutorManagement tutorManagement;

  late final EndpointGreeting greeting;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'agent': agent,
    'assessment': assessment,
    'authentication': authentication,
    'curriculum': curriculum,
    'demo': demo,
    'enrollment': enrollment,
    'home': home,
    'kyc': kyc,
    'ledger': ledger,
    'live': live,
    'notification': notification,
    'rating': rating,
    'recording': recording,
    'reporting': reporting,
    'storage': storage,
    'tutor': tutor,
    'tutorManagement': tutorManagement,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
