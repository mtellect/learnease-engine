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
import 'dart:typed_data' as _idt;
import 'package:learnease_server/src/generated/features/admin/models/platform_settings.dart'
    as _isrhaaky;
import 'package:learnease_server/src/generated/features/admin/models/sub_agent_grant.dart'
    as _in9soix6;
import 'package:learnease_server/src/generated/features/admin/models/user_status.dart'
    as _iy5g0h19;
import 'package:learnease_server/src/generated/features/agent/models/agent_application_request.dart'
    as _i7q6fo5m;
import 'package:learnease_server/src/generated/features/assessment/models/take_home_assign_request.dart'
    as _i6g9vp4q;
import 'package:learnease_server/src/generated/features/auth/models/login_request.dart'
    as _ifjnv8bs;
import 'package:learnease_server/src/generated/features/auth/models/user_role.dart'
    as _i4qf92w5;
import 'package:learnease_server/src/generated/features/curriculum/models/curriculum_track.dart'
    as _ius48lsc;
import 'package:learnease_server/src/generated/features/enrollment/models/reschedule_request.dart'
    as _i0jl8fap;
import 'package:learnease_server/src/generated/features/live/models/live_chat_request.dart'
    as _idepigat;
import 'package:learnease_server/src/generated/features/live/models/live_join_request.dart'
    as _iagjd8us;
import 'package:learnease_server/src/generated/features/notification/models/notification_preference.dart'
    as _iffu7jy6;
import 'package:learnease_server/src/generated/features/rating/models/rating.dart'
    as _ilqgpq5q;
import 'package:learnease_server/src/generated/features/tutor/models/tutor_application_request.dart'
    as _ilqyezys;
import 'package:serverpod/serverpod.dart' as _is;
import '../features/admin/endpoints/admin_endpoint.dart' as _ijznxplz;
import '../features/agent/endpoints/agent_endpoint.dart' as _inr20sn6;
import '../features/assessment/endpoints/assessment_endpoint.dart' as _i7h3gbdc;
import '../features/auth/endpoints/authentication_endpoint.dart' as _i3vhwbq3;
import '../features/curriculum/endpoints/curriculum_endpoint.dart' as _isd3psz7;
import '../features/demo/endpoints/demo_endpoint.dart' as _i4m24q7n;
import '../features/enrollment/endpoints/enrollment_endpoint.dart' as _i1u3wd5m;
import '../features/home/endpoints/home_endpoint.dart' as _i0mdzs76;
import '../features/kyc/endpoints/kyc_endpoint.dart' as _igqowdv2;
import '../features/ledger/endpoints/ledger_endpoint.dart' as _ikjhnuxm;
import '../features/live/endpoints/live_endpoint.dart' as _ik6zlz2e;
import '../features/notification/endpoints/notification_endpoint.dart'
    as _ih6qpdeq;
import '../features/rating/endpoints/rating_endpoint.dart' as _ilgc4sw1;
import '../features/recording/endpoints/recording_endpoint.dart' as _ir3ev2sb;
import '../features/reporting/endpoints/reporting_endpoint.dart' as _i1e9ybuq;
import '../features/storage/endpoints/storage_endpoint.dart' as _iw3j6ci6;
import '../features/tutor/endpoints/tutor_endpoint.dart' as _i01o0ssn;
import '../features/tutor_management/endpoints/tutor_management_endpoint.dart'
    as _it1l8w8c;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'admin': _ijznxplz.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'agent': _inr20sn6.AgentEndpoint()
        ..initialize(
          server,
          'agent',
          null,
        ),
      'assessment': _i7h3gbdc.AssessmentEndpoint()
        ..initialize(
          server,
          'assessment',
          null,
        ),
      'authentication': _i3vhwbq3.AuthenticationEndpoint()
        ..initialize(
          server,
          'authentication',
          null,
        ),
      'curriculum': _isd3psz7.CurriculumEndpoint()
        ..initialize(
          server,
          'curriculum',
          null,
        ),
      'demo': _i4m24q7n.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'enrollment': _i1u3wd5m.EnrollmentEndpoint()
        ..initialize(
          server,
          'enrollment',
          null,
        ),
      'home': _i0mdzs76.HomeEndpoint()
        ..initialize(
          server,
          'home',
          null,
        ),
      'kyc': _igqowdv2.KycEndpoint()
        ..initialize(
          server,
          'kyc',
          null,
        ),
      'ledger': _ikjhnuxm.LedgerEndpoint()
        ..initialize(
          server,
          'ledger',
          null,
        ),
      'live': _ik6zlz2e.LiveEndpoint()
        ..initialize(
          server,
          'live',
          null,
        ),
      'notification': _ih6qpdeq.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'rating': _ilgc4sw1.RatingEndpoint()
        ..initialize(
          server,
          'rating',
          null,
        ),
      'recording': _ir3ev2sb.RecordingEndpoint()
        ..initialize(
          server,
          'recording',
          null,
        ),
      'reporting': _i1e9ybuq.ReportingEndpoint()
        ..initialize(
          server,
          'reporting',
          null,
        ),
      'storage': _iw3j6ci6.StorageEndpoint()
        ..initialize(
          server,
          'storage',
          null,
        ),
      'tutor': _i01o0ssn.TutorEndpoint()
        ..initialize(
          server,
          'tutor',
          null,
        ),
      'tutorManagement': _it1l8w8c.TutorManagementEndpoint()
        ..initialize(
          server,
          'tutorManagement',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getSettings': _is.MethodConnector(
          name: 'getSettings',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ijznxplz.AdminEndpoint)
                  .getSettings(session),
        ),
        'updateSettings': _is.MethodConnector(
          name: 'updateSettings',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'settings': _is.ParameterDescription(
              name: 'settings',
              type: _is.getType<_isrhaaky.PlatformSettings>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ijznxplz.AdminEndpoint)
                  .updateSettings(
                    session,
                    params['actorIdentity'],
                    params['settings'],
                  ),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).listUsers(
                    session,
                    role: params['role'],
                    status: params['status'],
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                  ),
        ),
        'setUserStatus': _is.MethodConnector(
          name: 'setUserStatus',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'identity': _is.ParameterDescription(
              name: 'identity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_iy5g0h19.UserStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).setUserStatus(
                    session,
                    params['actorIdentity'],
                    params['identity'],
                    params['status'],
                  ),
        ),
        'listAuditLog': _is.MethodConnector(
          name: 'listAuditLog',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).listAuditLog(
                    session,
                    actorIdentity: params['actorIdentity'],
                    action: params['action'],
                    limit: params['limit'],
                  ),
        ),
        'recordAudit': _is.MethodConnector(
          name: 'recordAudit',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'actorRole': _is.ParameterDescription(
              name: 'actorRole',
              type: _is.getType<_i4qf92w5.UserRole>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetType': _is.ParameterDescription(
              name: 'targetType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'targetId': _is.ParameterDescription(
              name: 'targetId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'detail': _is.ParameterDescription(
              name: 'detail',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).recordAudit(
                    session,
                    params['actorIdentity'],
                    params['actorRole'],
                    params['action'],
                    targetType: params['targetType'],
                    targetId: params['targetId'],
                    detail: params['detail'],
                  ),
        ),
        'reviewQueue': _is.MethodConnector(
          name: 'reviewQueue',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).reviewQueue(
                    session,
                    status: params['status'],
                  ),
        ),
        'approveApplication': _is.MethodConnector(
          name: 'approveApplication',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ijznxplz.AdminEndpoint)
                  .approveApplication(
                    session,
                    params['actorIdentity'],
                    params['id'],
                  ),
        ),
        'rejectApplication': _is.MethodConnector(
          name: 'rejectApplication',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ijznxplz.AdminEndpoint)
                  .rejectApplication(
                    session,
                    params['actorIdentity'],
                    params['id'],
                  ),
        ),
        'listSubAgents': _is.MethodConnector(
          name: 'listSubAgents',
          params: {
            'agentId': _is.ParameterDescription(
              name: 'agentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).listSubAgents(
                    session,
                    params['agentId'],
                  ),
        ),
        'grantSubAgent': _is.MethodConnector(
          name: 'grantSubAgent',
          params: {
            'actorIdentity': _is.ParameterDescription(
              name: 'actorIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'grant': _is.ParameterDescription(
              name: 'grant',
              type: _is.getType<_in9soix6.SubAgentGrant>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _ijznxplz.AdminEndpoint).grantSubAgent(
                    session,
                    params['actorIdentity'],
                    params['grant'],
                  ),
        ),
        'evaluateDiscount': _is.MethodConnector(
          name: 'evaluateDiscount',
          params: {
            'agentId': _is.ParameterDescription(
              name: 'agentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subAgentIdentity': _is.ParameterDescription(
              name: 'subAgentIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'discountPct': _is.ParameterDescription(
              name: 'discountPct',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ijznxplz.AdminEndpoint)
                  .evaluateDiscount(
                    session,
                    params['agentId'],
                    params['subAgentIdentity'],
                    params['discountPct'],
                  ),
        ),
      },
    );
    connectors['agent'] = _is.EndpointConnector(
      name: 'agent',
      endpoint: endpoints['agent']!,
      methodConnectors: {
        'listSubjects': _is.MethodConnector(
          name: 'listSubjects',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['agent'] as _inr20sn6.AgentEndpoint)
                  .listSubjects(session),
        ),
        'listTiers': _is.MethodConnector(
          name: 'listTiers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['agent'] as _inr20sn6.AgentEndpoint)
                  .listTiers(session),
        ),
        'submitApplication': _is.MethodConnector(
          name: 'submitApplication',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i7q6fo5m.AgentApplicationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['agent'] as _inr20sn6.AgentEndpoint)
                  .submitApplication(
                    session,
                    params['request'],
                  ),
        ),
      },
    );
    connectors['assessment'] = _is.EndpointConnector(
      name: 'assessment',
      endpoint: endpoints['assessment']!,
      methodConnectors: {
        'getTakeHomeDetail': _is.MethodConnector(
          name: 'getTakeHomeDetail',
          params: {
            'takeHomeId': _is.ParameterDescription(
              name: 'takeHomeId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .getTakeHomeDetail(
                        session,
                        params['takeHomeId'],
                      ),
        ),
        'submitTakeHome': _is.MethodConnector(
          name: 'submitTakeHome',
          params: {
            'takeHomeId': _is.ParameterDescription(
              name: 'takeHomeId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answers': _is.ParameterDescription(
              name: 'answers',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
            'uploadRef': _is.ParameterDescription(
              name: 'uploadRef',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .submitTakeHome(
                        session,
                        params['takeHomeId'],
                        params['answers'],
                        params['uploadRef'],
                      ),
        ),
        'gradeTakeHome': _is.MethodConnector(
          name: 'gradeTakeHome',
          params: {
            'takeHomeId': _is.ParameterDescription(
              name: 'takeHomeId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'grade': _is.ParameterDescription(
              name: 'grade',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'feedback': _is.ParameterDescription(
              name: 'feedback',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .gradeTakeHome(
                        session,
                        params['takeHomeId'],
                        params['grade'],
                        params['feedback'],
                      ),
        ),
        'getCycleProgress': _is.MethodConnector(
          name: 'getCycleProgress',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .getCycleProgress(
                        session,
                        params['cycleId'],
                      ),
        ),
        'listSessionTakeHomes': _is.MethodConnector(
          name: 'listSessionTakeHomes',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .listSessionTakeHomes(
                        session,
                        params['sessionId'],
                      ),
        ),
        'assignTakeHome': _is.MethodConnector(
          name: 'assignTakeHome',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i6g9vp4q.TakeHomeAssignRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _i7h3gbdc.AssessmentEndpoint)
                      .assignTakeHome(
                        session,
                        params['request'],
                      ),
        ),
      },
    );
    connectors['authentication'] = _is.EndpointConnector(
      name: 'authentication',
      endpoint: endpoints['authentication']!,
      methodConnectors: {
        'authenticate': _is.MethodConnector(
          name: 'authenticate',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ifjnv8bs.LoginRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['authentication']
                          as _i3vhwbq3.AuthenticationEndpoint)
                      .authenticate(
                        session,
                        params['request'],
                      ),
        ),
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['authentication']
                          as _i3vhwbq3.AuthenticationEndpoint)
                      .getProfile(
                        session,
                        params['token'],
                      ),
        ),
      },
    );
    connectors['curriculum'] = _is.EndpointConnector(
      name: 'curriculum',
      endpoint: endpoints['curriculum']!,
      methodConnectors: {
        'getSubjects': _is.MethodConnector(
          name: 'getSubjects',
          params: {
            'track': _is.ParameterDescription(
              name: 'track',
              type: _is.getType<_ius48lsc.CurriculumTrack>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['curriculum'] as _isd3psz7.CurriculumEndpoint)
                      .getSubjects(
                        session,
                        params['track'],
                      ),
        ),
        'getTopics': _is.MethodConnector(
          name: 'getTopics',
          params: {
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'track': _is.ParameterDescription(
              name: 'track',
              type: _is.getType<_ius48lsc.CurriculumTrack>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['curriculum'] as _isd3psz7.CurriculumEndpoint)
                      .getTopics(
                        session,
                        params['subjectCode'],
                        params['track'],
                      ),
        ),
        'getTopicTree': _is.MethodConnector(
          name: 'getTopicTree',
          params: {
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'track': _is.ParameterDescription(
              name: 'track',
              type: _is.getType<_ius48lsc.CurriculumTrack>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['curriculum'] as _isd3psz7.CurriculumEndpoint)
                      .getTopicTree(
                        session,
                        params['subjectCode'],
                        params['track'],
                      ),
        ),
        'getPlan': _is.MethodConnector(
          name: 'getPlan',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectLineId': _is.ParameterDescription(
              name: 'subjectLineId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['curriculum'] as _isd3psz7.CurriculumEndpoint)
                      .getPlan(
                        session,
                        params['cycleId'],
                        params['subjectLineId'],
                      ),
        ),
        'createPlan': _is.MethodConnector(
          name: 'createPlan',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectLineId': _is.ParameterDescription(
              name: 'subjectLineId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'track': _is.ParameterDescription(
              name: 'track',
              type: _is.getType<_ius48lsc.CurriculumTrack>(),
              nullable: false,
            ),
            'topicIds': _is.ParameterDescription(
              name: 'topicIds',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'sessionTopicMap': _is.ParameterDescription(
              name: 'sessionTopicMap',
              type: _is.getType<Map<int, String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['curriculum'] as _isd3psz7.CurriculumEndpoint)
                      .createPlan(
                        session,
                        params['cycleId'],
                        params['subjectLineId'],
                        params['subjectCode'],
                        params['track'],
                        params['topicIds'],
                        params['sessionTopicMap'],
                      ),
        ),
      },
    );
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'listSubjects': _is.MethodConnector(
          name: 'listSubjects',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _i4m24q7n.DemoEndpoint)
                  .listSubjects(session),
        ),
        'myWards': _is.MethodConnector(
          name: 'myWards',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _i4m24q7n.DemoEndpoint).myWards(
                session,
              ),
        ),
        'rankTutors': _is.MethodConnector(
          name: 'rankTutors',
          params: {
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).rankTutors(
                    session,
                    params['subjectCode'],
                  ),
        ),
        'tutorSlots': _is.MethodConnector(
          name: 'tutorSlots',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).tutorSlots(
                    session,
                    params['tutorId'],
                  ),
        ),
        'requestDemo': _is.MethodConnector(
          name: 'requestDemo',
          params: {
            'wardId': _is.ParameterDescription(
              name: 'wardId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectCode': _is.ParameterDescription(
              name: 'subjectCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'slotId': _is.ParameterDescription(
              name: 'slotId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).requestDemo(
                    session,
                    params['wardId'],
                    params['subjectCode'],
                    params['tutorId'],
                    params['slotId'],
                  ),
        ),
        'demoResult': _is.MethodConnector(
          name: 'demoResult',
          params: {
            'bookingId': _is.ParameterDescription(
              name: 'bookingId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['demo'] as _i4m24q7n.DemoEndpoint).demoResult(
                    session,
                    params['bookingId'],
                  ),
        ),
      },
    );
    connectors['enrollment'] = _is.EndpointConnector(
      name: 'enrollment',
      endpoint: endpoints['enrollment']!,
      methodConnectors: {
        'listEnrollments': _is.MethodConnector(
          name: 'listEnrollments',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .listEnrollments(
                        session,
                        status: params['status'],
                        search: params['search'],
                        pageNo: params['pageNo'],
                        pageSize: params['pageSize'],
                        orderBy: params['orderBy'],
                        ascending: params['ascending'],
                      ),
        ),
        'getEnrollment': _is.MethodConnector(
          name: 'getEnrollment',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .getEnrollment(
                        session,
                        params['id'],
                      ),
        ),
        'listChildCycles': _is.MethodConnector(
          name: 'listChildCycles',
          params: {
            'childId': _is.ParameterDescription(
              name: 'childId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .listChildCycles(
                        session,
                        params['childId'],
                      ),
        ),
        'getCycle': _is.MethodConnector(
          name: 'getCycle',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .getCycle(
                        session,
                        params['id'],
                      ),
        ),
        'getOffer': _is.MethodConnector(
          name: 'getOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .getOffer(
                        session,
                        params['offerId'],
                      ),
        ),
        'acceptOffer': _is.MethodConnector(
          name: 'acceptOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .acceptOffer(
                        session,
                        params['offerId'],
                      ),
        ),
        'attemptAddSubject': _is.MethodConnector(
          name: 'attemptAddSubject',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subject': _is.ParameterDescription(
              name: 'subject',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .attemptAddSubject(
                        session,
                        params['cycleId'],
                        params['subject'],
                      ),
        ),
        'requestReschedule': _is.MethodConnector(
          name: 'requestReschedule',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i0jl8fap.RescheduleRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .requestReschedule(
                        session,
                        params['request'],
                      ),
        ),
        'approveReschedule': _is.MethodConnector(
          name: 'approveReschedule',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .approveReschedule(
                        session,
                        params['requestId'],
                      ),
        ),
        'requestRetake': _is.MethodConnector(
          name: 'requestRetake',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .requestRetake(
                        session,
                        params['cycleId'],
                      ),
        ),
        'approveRetake': _is.MethodConnector(
          name: 'approveRetake',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .approveRetake(
                        session,
                        params['cycleId'],
                      ),
        ),
        'completeCycle': _is.MethodConnector(
          name: 'completeCycle',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .completeCycle(
                        session,
                        params['cycleId'],
                      ),
        ),
        'listAttendance': _is.MethodConnector(
          name: 'listAttendance',
          params: {
            'cycleId': _is.ParameterDescription(
              name: 'cycleId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _i1u3wd5m.EnrollmentEndpoint)
                      .listAttendance(
                        session,
                        params['cycleId'],
                      ),
        ),
      },
    );
    connectors['home'] = _is.EndpointConnector(
      name: 'home',
      endpoint: endpoints['home']!,
      methodConnectors: {
        'studentSessions': _is.MethodConnector(
          name: 'studentSessions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .studentSessions(session),
        ),
        'tutorSessions': _is.MethodConnector(
          name: 'tutorSessions',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .tutorSessions(session),
        ),
        'studentTakeHomes': _is.MethodConnector(
          name: 'studentTakeHomes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .studentTakeHomes(session),
        ),
        'tutorTakeHomes': _is.MethodConnector(
          name: 'tutorTakeHomes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .tutorTakeHomes(session),
        ),
        'studentWallet': _is.MethodConnector(
          name: 'studentWallet',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .studentWallet(session),
        ),
        'tutorWallet': _is.MethodConnector(
          name: 'tutorWallet',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .tutorWallet(session),
        ),
        'getStudentCourses': _is.MethodConnector(
          name: 'getStudentCourses',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .getStudentCourses(
                    session,
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                    orderBy: params['orderBy'],
                    ascending: params['ascending'],
                  ),
        ),
        'getStudentTakeHomes': _is.MethodConnector(
          name: 'getStudentTakeHomes',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .getStudentTakeHomes(
                    session,
                    status: params['status'],
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                    orderBy: params['orderBy'],
                    ascending: params['ascending'],
                  ),
        ),
        'getStudentSessions': _is.MethodConnector(
          name: 'getStudentSessions',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'day': _is.ParameterDescription(
              name: 'day',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .getStudentSessions(
                    session,
                    status: params['status'],
                    day: params['day'],
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                    orderBy: params['orderBy'],
                    ascending: params['ascending'],
                  ),
        ),
        'getTutorStudents': _is.MethodConnector(
          name: 'getTutorStudents',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['home'] as _i0mdzs76.HomeEndpoint)
                  .getTutorStudents(
                    session,
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                    orderBy: params['orderBy'],
                    ascending: params['ascending'],
                  ),
        ),
        'getAgentTutors': _is.MethodConnector(
          name: 'getAgentTutors',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderBy': _is.ParameterDescription(
              name: 'orderBy',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ascending': _is.ParameterDescription(
              name: 'ascending',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['home'] as _i0mdzs76.HomeEndpoint).getAgentTutors(
                    session,
                    search: params['search'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                    orderBy: params['orderBy'],
                    ascending: params['ascending'],
                  ),
        ),
      },
    );
    connectors['kyc'] = _is.EndpointConnector(
      name: 'kyc',
      endpoint: endpoints['kyc']!,
      methodConnectors: {
        'submitKyc': _is.MethodConnector(
          name: 'submitKyc',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i4qf92w5.UserRole>(),
              nullable: false,
            ),
            'documentType': _is.ParameterDescription(
              name: 'documentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'documentUrl': _is.ParameterDescription(
              name: 'documentUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'selfieUrl': _is.ParameterDescription(
              name: 'selfieUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['kyc'] as _igqowdv2.KycEndpoint).submitKyc(
                session,
                params['userId'],
                params['role'],
                params['documentType'],
                params['documentUrl'],
                params['selfieUrl'],
              ),
        ),
        'getStatus': _is.MethodConnector(
          name: 'getStatus',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['kyc'] as _igqowdv2.KycEndpoint).getStatus(
                session,
                params['userId'],
              ),
        ),
        'verifyKyc': _is.MethodConnector(
          name: 'verifyKyc',
          params: {
            'submissionId': _is.ParameterDescription(
              name: 'submissionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'passed': _is.ParameterDescription(
              name: 'passed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'vendorRef': _is.ParameterDescription(
              name: 'vendorRef',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['kyc'] as _igqowdv2.KycEndpoint).verifyKyc(
                session,
                params['submissionId'],
                params['passed'],
                vendorRef: params['vendorRef'],
              ),
        ),
        'captureBank': _is.MethodConnector(
          name: 'captureBank',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bankName': _is.ParameterDescription(
              name: 'bankName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'accountNumber': _is.ParameterDescription(
              name: 'accountNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'holderName': _is.ParameterDescription(
              name: 'holderName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verifiedFullName': _is.ParameterDescription(
              name: 'verifiedFullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['kyc'] as _igqowdv2.KycEndpoint).captureBank(
                    session,
                    params['userId'],
                    params['bankName'],
                    params['accountNumber'],
                    params['holderName'],
                    params['verifiedFullName'],
                  ),
        ),
        'getBankDetails': _is.MethodConnector(
          name: 'getBankDetails',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['kyc'] as _igqowdv2.KycEndpoint).getBankDetails(
                    session,
                    params['userId'],
                  ),
        ),
        'isKycValid': _is.MethodConnector(
          name: 'isKycValid',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['kyc'] as _igqowdv2.KycEndpoint).isKycValid(
                session,
                params['userId'],
              ),
        ),
        'complianceLog': _is.MethodConnector(
          name: 'complianceLog',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['kyc'] as _igqowdv2.KycEndpoint).complianceLog(
                    session,
                    userId: params['userId'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['ledger'] = _is.EndpointConnector(
      name: 'ledger',
      endpoint: endpoints['ledger']!,
      methodConnectors: {
        'summary': _is.MethodConnector(
          name: 'summary',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint).summary(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'topUp': _is.MethodConnector(
          name: 'topUp',
          params: {
            'accountId': _is.ParameterDescription(
              name: 'accountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint).topUp(
                    session,
                    params['accountId'],
                    params['amount'],
                  ),
        ),
        'transfer': _is.MethodConnector(
          name: 'transfer',
          params: {
            'fromAccountId': _is.ParameterDescription(
              name: 'fromAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toAccountId': _is.ParameterDescription(
              name: 'toAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceTag': _is.ParameterDescription(
              name: 'sourceTag',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint).transfer(
                    session,
                    params['fromAccountId'],
                    params['toAccountId'],
                    params['amount'],
                    params['description'],
                    sourceTag: params['sourceTag'],
                  ),
        ),
        'chargeCycleFee': _is.MethodConnector(
          name: 'chargeCycleFee',
          params: {
            'parentAccountId': _is.ParameterDescription(
              name: 'parentAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'agentAccountId': _is.ParameterDescription(
              name: 'agentAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint)
                  .chargeCycleFee(
                    session,
                    params['parentAccountId'],
                    params['agentAccountId'],
                    params['amount'],
                  ),
        ),
        'postTutorEarning': _is.MethodConnector(
          name: 'postTutorEarning',
          params: {
            'agentAccountId': _is.ParameterDescription(
              name: 'agentAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tutorAccountId': _is.ParameterDescription(
              name: 'tutorAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint)
                  .postTutorEarning(
                    session,
                    params['agentAccountId'],
                    params['tutorAccountId'],
                    params['amount'],
                    params['sessionId'],
                  ),
        ),
        'chargeSeat': _is.MethodConnector(
          name: 'chargeSeat',
          params: {
            'agentAccountId': _is.ParameterDescription(
              name: 'agentAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tier': _is.ParameterDescription(
              name: 'tier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint).chargeSeat(
                    session,
                    params['agentAccountId'],
                    params['tier'],
                    params['amount'],
                  ),
        ),
        'withdraw': _is.MethodConnector(
          name: 'withdraw',
          params: {
            'tutorAccountId': _is.ParameterDescription(
              name: 'tutorAccountId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _ikjhnuxm.LedgerEndpoint).withdraw(
                    session,
                    params['tutorAccountId'],
                    params['amount'],
                  ),
        ),
      },
    );
    connectors['live'] = _is.EndpointConnector(
      name: 'live',
      endpoint: endpoints['live']!,
      methodConnectors: {
        'sessionToken': _is.MethodConnector(
          name: 'sessionToken',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iagjd8us.LiveJoinRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['live'] as _ik6zlz2e.LiveEndpoint).sessionToken(
                    session,
                    params['request'],
                  ),
        ),
        'participants': _is.MethodConnector(
          name: 'participants',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['live'] as _ik6zlz2e.LiveEndpoint).participants(
                    session,
                    params['sessionId'],
                  ),
        ),
        'sessionInfo': _is.MethodConnector(
          name: 'sessionInfo',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['live'] as _ik6zlz2e.LiveEndpoint).sessionInfo(
                    session,
                    params['sessionId'],
                  ),
        ),
        'muteParticipant': _is.MethodConnector(
          name: 'muteParticipant',
          params: {
            'roomName': _is.ParameterDescription(
              name: 'roomName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'identity': _is.ParameterDescription(
              name: 'identity',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['live'] as _ik6zlz2e.LiveEndpoint).muteParticipant(
                    session,
                    params['roomName'],
                    params['identity'],
                  ),
        ),
        'removeParticipant': _is.MethodConnector(
          name: 'removeParticipant',
          params: {
            'roomName': _is.ParameterDescription(
              name: 'roomName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'identity': _is.ParameterDescription(
              name: 'identity',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['live'] as _ik6zlz2e.LiveEndpoint)
                  .removeParticipant(
                    session,
                    params['roomName'],
                    params['identity'],
                  ),
        ),
        'noteObserverEvent': _is.MethodConnector(
          name: 'noteObserverEvent',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'joined': _is.ParameterDescription(
              name: 'joined',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['live'] as _ik6zlz2e.LiveEndpoint)
                  .noteObserverEvent(
                    session,
                    params['sessionId'],
                    params['displayName'],
                    params['joined'],
                  ),
        ),
        'listChatMessages': _is.MethodConnector(
          name: 'listChatMessages',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['live'] as _ik6zlz2e.LiveEndpoint)
                  .listChatMessages(
                    session,
                    params['sessionId'],
                  ),
        ),
        'sendChatMessage': _is.MethodConnector(
          name: 'sendChatMessage',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_idepigat.LiveChatRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['live'] as _ik6zlz2e.LiveEndpoint).sendChatMessage(
                    session,
                    params['request'],
                  ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'getPreferences': _is.MethodConnector(
          name: 'getPreferences',
          params: {
            'identity': _is.ParameterDescription(
              name: 'identity',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ih6qpdeq.NotificationEndpoint)
                      .getPreferences(
                        session,
                        params['identity'],
                      ),
        ),
        'setPreferences': _is.MethodConnector(
          name: 'setPreferences',
          params: {
            'preference': _is.ParameterDescription(
              name: 'preference',
              type: _is.getType<_iffu7jy6.NotificationPreference>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ih6qpdeq.NotificationEndpoint)
                      .setPreferences(
                        session,
                        params['preference'],
                      ),
        ),
        'send': _is.MethodConnector(
          name: 'send',
          params: {
            'event': _is.ParameterDescription(
              name: 'event',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'recipientIdentity': _is.ParameterDescription(
              name: 'recipientIdentity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'transactional': _is.ParameterDescription(
              name: 'transactional',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'critical': _is.ParameterDescription(
              name: 'critical',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ih6qpdeq.NotificationEndpoint)
                      .send(
                        session,
                        params['event'],
                        params['recipientIdentity'],
                        params['title'],
                        params['body'],
                        transactional: params['transactional'],
                        critical: params['critical'],
                      ),
        ),
        'log': _is.MethodConnector(
          name: 'log',
          params: {
            'identity': _is.ParameterDescription(
              name: 'identity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ih6qpdeq.NotificationEndpoint)
                      .log(
                        session,
                        params['identity'],
                        limit: params['limit'],
                      ),
        ),
      },
    );
    connectors['rating'] = _is.EndpointConnector(
      name: 'rating',
      endpoint: endpoints['rating']!,
      methodConnectors: {
        'submitRating': _is.MethodConnector(
          name: 'submitRating',
          params: {
            'rating': _is.ParameterDescription(
              name: 'rating',
              type: _is.getType<_ilqgpq5q.Rating>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rating'] as _ilgc4sw1.RatingEndpoint)
                  .submitRating(
                    session,
                    params['rating'],
                  ),
        ),
        'getTutorRatings': _is.MethodConnector(
          name: 'getTutorRatings',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rating'] as _ilgc4sw1.RatingEndpoint)
                  .getTutorRatings(
                    session,
                    params['tutorId'],
                  ),
        ),
        'getClassRatings': _is.MethodConnector(
          name: 'getClassRatings',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rating'] as _ilgc4sw1.RatingEndpoint)
                  .getClassRatings(
                    session,
                    params['sessionId'],
                  ),
        ),
      },
    );
    connectors['recording'] = _is.EndpointConnector(
      name: 'recording',
      endpoint: endpoints['recording']!,
      methodConnectors: {
        'retentionPolicy': _is.MethodConnector(
          name: 'retentionPolicy',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .retentionPolicy(session),
        ),
        'listRecordings': _is.MethodConnector(
          name: 'listRecordings',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'pageNo': _is.ParameterDescription(
              name: 'pageNo',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .listRecordings(
                    session,
                    sessionId: params['sessionId'],
                    status: params['status'],
                    pageNo: params['pageNo'],
                    pageSize: params['pageSize'],
                  ),
        ),
        'getRecording': _is.MethodConnector(
          name: 'getRecording',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .getRecording(
                    session,
                    params['id'],
                  ),
        ),
        'startRecording': _is.MethodConnector(
          name: 'startRecording',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .startRecording(
                    session,
                    params['sessionId'],
                  ),
        ),
        'stopRecording': _is.MethodConnector(
          name: 'stopRecording',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .stopRecording(
                    session,
                    params['sessionId'],
                  ),
        ),
        'processRecording': _is.MethodConnector(
          name: 'processRecording',
          params: {
            'sessionId': _is.ParameterDescription(
              name: 'sessionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['recording'] as _ir3ev2sb.RecordingEndpoint)
                  .processRecording(
                    session,
                    params['sessionId'],
                  ),
        ),
      },
    );
    connectors['reporting'] = _is.EndpointConnector(
      name: 'reporting',
      endpoint: endpoints['reporting']!,
      methodConnectors: {
        'getReport': _is.MethodConnector(
          name: 'getReport',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<_i4qf92w5.UserRole>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'requesterRole': _is.ParameterDescription(
              name: 'requesterRole',
              type: _is.getType<_i4qf92w5.UserRole?>(),
              nullable: true,
            ),
            'requesterIdentity': _is.ParameterDescription(
              name: 'requesterIdentity',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reporting'] as _i1e9ybuq.ReportingEndpoint)
                  .getReport(
                    session,
                    params['role'],
                    params['id'],
                    requesterRole: params['requesterRole'],
                    requesterIdentity: params['requesterIdentity'],
                  ),
        ),
        'exportCsv': _is.MethodConnector(
          name: 'exportCsv',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['reporting'] as _i1e9ybuq.ReportingEndpoint)
                  .exportCsv(
                    session,
                    params['role'],
                    params['id'],
                  ),
        ),
      },
    );
    connectors['storage'] = _is.EndpointConnector(
      name: 'storage',
      endpoint: endpoints['storage']!,
      methodConnectors: {
        'uploadFile': _is.MethodConnector(
          name: 'uploadFile',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bytes': _is.ParameterDescription(
              name: 'bytes',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
            'folder': _is.ParameterDescription(
              name: 'folder',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _iw3j6ci6.StorageEndpoint)
                  .uploadFile(
                    session,
                    params['fileName'],
                    params['bytes'],
                    folder: params['folder'],
                    contentType: params['contentType'],
                  ),
        ),
        'getPublicUrl': _is.MethodConnector(
          name: 'getPublicUrl',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _iw3j6ci6.StorageEndpoint)
                  .getPublicUrl(
                    session,
                    params['path'],
                  ),
        ),
        'deleteFile': _is.MethodConnector(
          name: 'deleteFile',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _iw3j6ci6.StorageEndpoint)
                  .deleteFile(
                    session,
                    params['path'],
                  ),
        ),
        'uploadFiles': _is.MethodConnector(
          name: 'uploadFiles',
          params: {
            'files': _is.ParameterDescription(
              name: 'files',
              type: _is.getType<Map<String, _idt.ByteData>>(),
              nullable: false,
            ),
            'folder': _is.ParameterDescription(
              name: 'folder',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _iw3j6ci6.StorageEndpoint)
                  .uploadFiles(
                    session,
                    params['files'],
                    folder: params['folder'],
                  ),
        ),
        'getUploadUrls': _is.MethodConnector(
          name: 'getUploadUrls',
          params: {
            'fileNames': _is.ParameterDescription(
              name: 'fileNames',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'folder': _is.ParameterDescription(
              name: 'folder',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _iw3j6ci6.StorageEndpoint)
                  .getUploadUrls(
                    session,
                    params['fileNames'],
                    folder: params['folder'],
                  ),
        ),
      },
    );
    connectors['tutor'] = _is.EndpointConnector(
      name: 'tutor',
      endpoint: endpoints['tutor']!,
      methodConnectors: {
        'listSubjects': _is.MethodConnector(
          name: 'listSubjects',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _i01o0ssn.TutorEndpoint)
                  .listSubjects(session),
        ),
        'listSlots': _is.MethodConnector(
          name: 'listSlots',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _i01o0ssn.TutorEndpoint)
                  .listSlots(session),
        ),
        'submitApplication': _is.MethodConnector(
          name: 'submitApplication',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_ilqyezys.TutorApplicationRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _i01o0ssn.TutorEndpoint)
                  .submitApplication(
                    session,
                    params['request'],
                  ),
        ),
      },
    );
    connectors['tutorManagement'] = _is.EndpointConnector(
      name: 'tutorManagement',
      endpoint: endpoints['tutorManagement']!,
      methodConnectors: {
        'listApplications': _is.MethodConnector(
          name: 'listApplications',
          params: {
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .listApplications(
                        session,
                        status: params['status'],
                      ),
        ),
        'approveApplication': _is.MethodConnector(
          name: 'approveApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .approveApplication(
                        session,
                        params['id'],
                      ),
        ),
        'rejectApplication': _is.MethodConnector(
          name: 'rejectApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .rejectApplication(
                        session,
                        params['id'],
                      ),
        ),
        'listOffers': _is.MethodConnector(
          name: 'listOffers',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .listOffers(
                        session,
                        params['tutorId'],
                      ),
        ),
        'acceptOffer': _is.MethodConnector(
          name: 'acceptOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .acceptOffer(
                        session,
                        params['offerId'],
                      ),
        ),
        'declineOffer': _is.MethodConnector(
          name: 'declineOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .declineOffer(
                        session,
                        params['offerId'],
                      ),
        ),
        'getEarnings': _is.MethodConnector(
          name: 'getEarnings',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .getEarnings(
                        session,
                        params['tutorId'],
                      ),
        ),
        'requestWithdrawal': _is.MethodConnector(
          name: 'requestWithdrawal',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amount': _is.ParameterDescription(
              name: 'amount',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .requestWithdrawal(
                        session,
                        params['tutorId'],
                        params['amount'],
                      ),
        ),
        'reassignTutor': _is.MethodConnector(
          name: 'reassignTutor',
          params: {
            'subjectLineId': _is.ParameterDescription(
              name: 'subjectLineId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tutorName': _is.ParameterDescription(
              name: 'tutorName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tutorManagement']
                          as _it1l8w8c.TutorManagementEndpoint)
                      .reassignTutor(
                        session,
                        params['subjectLineId'],
                        params['tutorId'],
                        params['tutorName'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
