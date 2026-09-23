/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:learnease_server/src/generated/features/admin/models/audit_log_entry.dart'
    as _isg0hs0q;
import 'package:learnease_server/src/generated/features/admin/models/sub_agent_grant.dart'
    as _in9soix6;
import 'package:learnease_server/src/generated/features/agent/models/agent_seat_tier.dart'
    as _ie0aq5qf;
import 'package:learnease_server/src/generated/features/agent/models/agent_subject_option.dart'
    as _ivoi0h9n;
import 'package:learnease_server/src/generated/features/curriculum/models/topic.dart'
    as _iyil0cls;
import 'package:learnease_server/src/generated/features/curriculum/models/topic_node.dart'
    as _ijs811ae;
import 'package:learnease_server/src/generated/features/demo/models/demo_slot.dart'
    as _isjghmua;
import 'package:learnease_server/src/generated/features/demo/models/demo_subject.dart'
    as _ia4f3gi1;
import 'package:learnease_server/src/generated/features/demo/models/demo_tutor.dart'
    as _ick0dj92;
import 'package:learnease_server/src/generated/features/demo/models/demo_ward.dart'
    as _itifazya;
import 'package:learnease_server/src/generated/features/enrollment/models/cycle.dart'
    as _i888bn0s;
import 'package:learnease_server/src/generated/features/enrollment/models/session_attendance.dart'
    as _ij8ghyml;
import 'package:learnease_server/src/generated/features/home/models/class_session.dart'
    as _imrfq3ad;
import 'package:learnease_server/src/generated/features/home/models/take_home.dart'
    as _i3r5e79s;
import 'package:learnease_server/src/generated/features/kyc/models/compliance_log_entry.dart'
    as _iakx6io8;
import 'package:learnease_server/src/generated/features/live/models/live_chat_message.dart'
    as _inm03gsq;
import 'package:learnease_server/src/generated/features/live/models/live_participant.dart'
    as _iyj4cxr4;
import 'package:learnease_server/src/generated/features/notification/models/notification_log_entry.dart'
    as _iirciogy;
import 'package:learnease_server/src/generated/features/storage/models/presigned_url_response.dart'
    as _ic4ffy7x;
import 'package:learnease_server/src/generated/features/tutor/models/tutor_slot_option.dart'
    as _ii4lbtbx;
import 'package:learnease_server/src/generated/features/tutor/models/tutor_subject_option.dart'
    as _i3okxvsy;
import 'package:learnease_server/src/generated/features/tutor_management/models/tutor_application.dart'
    as _iz23zqw9;
import 'package:learnease_server/src/generated/features/tutor_management/models/tutor_offer.dart'
    as _i2y5om2g;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'features/admin/models/audit_log_entry.dart' as _ia3qbovf;
import 'features/admin/models/discount_decision.dart' as _imn10qiy;
import 'features/admin/models/managed_user.dart' as _i9dsdw9y;
import 'features/admin/models/platform_settings.dart' as _ipuz009w;
import 'features/admin/models/sub_agent_grant.dart' as _ibr9t7qm;
import 'features/admin/models/user_list_response.dart' as _ianu7zq1;
import 'features/admin/models/user_status.dart' as _izjn2r03;
import 'features/agent/models/agent_application_request.dart' as _ixkygguu;
import 'features/agent/models/agent_application_result.dart' as _i8blkfv7;
import 'features/agent/models/agent_seat_tier.dart' as _iew8oidq;
import 'features/agent/models/agent_subject_option.dart' as _i296sf7p;
import 'features/assessment/models/cycle_progress.dart' as _iax7f0cx;
import 'features/assessment/models/take_home_assign_request.dart' as _iau1sbjm;
import 'features/assessment/models/take_home_detail.dart' as _i0jqk96y;
import 'features/assessment/models/take_home_question.dart' as _i58omcvk;
import 'features/assessment/models/take_home_submission.dart' as _icx3inmw;
import 'features/auth/models/login_request.dart' as _i95g2jxx;
import 'features/auth/models/login_result.dart' as _inaxhzv8;
import 'features/auth/models/user_profile.dart' as _ismk73gt;
import 'features/auth/models/user_role.dart' as _ibzm4nkn;
import 'features/curriculum/models/curriculum_plan.dart' as _izp1x4z5;
import 'features/curriculum/models/curriculum_track.dart' as _ih7al68x;
import 'features/curriculum/models/topic.dart' as _ivxoksk9;
import 'features/curriculum/models/topic_node.dart' as _i5t2yaar;
import 'features/demo/models/demo_assessment_view.dart' as _i8disqq0;
import 'features/demo/models/demo_booking.dart' as _i170oo69;
import 'features/demo/models/demo_slot.dart' as _izmkndlx;
import 'features/demo/models/demo_subject.dart' as _idgvylmn;
import 'features/demo/models/demo_tutor.dart' as _ibnar2xq;
import 'features/demo/models/demo_tutor_reason.dart' as _iutbwxrp;
import 'features/demo/models/demo_ward.dart' as _i9guv6qf;
import 'features/enrollment/models/attendance_status.dart' as _ia1eqzav;
import 'features/enrollment/models/cycle.dart' as _i6l7fu3g;
import 'features/enrollment/models/cycle_locked_exception.dart' as _i9ldti0e;
import 'features/enrollment/models/cycle_status.dart' as _ik3nc7hc;
import 'features/enrollment/models/enrollment.dart' as _i0ntauqp;
import 'features/enrollment/models/enrollment_list_response.dart' as _iz5dadui;
import 'features/enrollment/models/enrollment_offer.dart' as _il9pcgug;
import 'features/enrollment/models/enrollment_status.dart' as _iinno5us;
import 'features/enrollment/models/offer_status.dart' as _id4wsfid;
import 'features/enrollment/models/reschedule_request.dart' as _iy4d5vhe;
import 'features/enrollment/models/reschedule_status.dart' as _i5du1p77;
import 'features/enrollment/models/session_attendance.dart' as _ionribax;
import 'features/enrollment/models/subject_line.dart' as _iil0zk9g;
import 'features/home/models/class_session.dart' as _ioermhj5;
import 'features/home/models/course_list_response.dart' as _ijlakur3;
import 'features/home/models/course_summary.dart' as _ibsfyvfu;
import 'features/home/models/session_list_response.dart' as _i2ymty9v;
import 'features/home/models/session_status.dart' as _igzr0pdk;
import 'features/home/models/session_status_counts.dart' as _iobsnmn6;
import 'features/home/models/take_home.dart' as _if8f1ppr;
import 'features/home/models/take_home_counts.dart' as _id5ft23e;
import 'features/home/models/take_home_list_response.dart' as _ilctnhn0;
import 'features/home/models/take_home_status.dart' as _irek532s;
import 'features/home/models/take_home_type.dart' as _ip7wxul8;
import 'features/home/models/transaction_type.dart' as _i7q2fv40;
import 'features/home/models/tutor_earnings_response.dart' as _iy1liwpx;
import 'features/home/models/tutor_schedule_response.dart' as _i1xcbx51;
import 'features/home/models/tutor_session_list_response.dart' as _ijf7irk2;
import 'features/home/models/tutor_student.dart' as _ii2zclbg;
import 'features/home/models/tutor_student_list_response.dart' as _ilvmchbw;
import 'features/home/models/wallet.dart' as _ia432c4l;
import 'features/home/models/wallet_transaction.dart' as _izby2yu8;
import 'features/kyc/models/bank_details.dart' as _ie6q8ijn;
import 'features/kyc/models/compliance_log_entry.dart' as _iuh0bkq3;
import 'features/kyc/models/kyc_submission.dart' as _i1t93d5i;
import 'features/ledger/models/ledger_account.dart' as _iv8d7rug;
import 'features/ledger/models/ledger_direction.dart' as _ijk0i9dt;
import 'features/ledger/models/ledger_entry.dart' as _ijoxbek2;
import 'features/ledger/models/ledger_posting.dart' as _ifa2ywel;
import 'features/ledger/models/ledger_summary.dart' as _iv71ls99;
import 'features/ledger/models/wallet_balance.dart' as _iq0yp2m5;
import 'features/ledger/models/wallet_kind.dart' as _iwz3nsol;
import 'features/live/models/live_chat_message.dart' as _iz8pipni;
import 'features/live/models/live_chat_request.dart' as _iclq7rq5;
import 'features/live/models/live_join_request.dart' as _iss4t8tq;
import 'features/live/models/live_participant.dart' as _iazptsjq;
import 'features/live/models/live_session_info.dart' as _iih2g80c;
import 'features/live/models/live_session_token.dart' as _if466re2;
import 'features/notification/models/notification_channel.dart' as _iri3s2r9;
import 'features/notification/models/notification_log_entry.dart' as _ic8n1r9g;
import 'features/notification/models/notification_preference.dart' as _idfq597b;
import 'features/notification/models/notification_status.dart' as _ih4bz2fb;
import 'features/rating/models/rating.dart' as _i4kg7j8t;
import 'features/rating/models/rating_summary.dart' as _ii1hncgn;
import 'features/rating/models/rating_target.dart' as _iqsem742;
import 'features/recording/models/recording.dart' as _i5xwnemy;
import 'features/recording/models/recording_list_response.dart' as _il69bd30;
import 'features/recording/models/recording_policy.dart' as _ia7zywde;
import 'features/recording/models/recording_status.dart' as _i0k5itu1;
import 'features/reporting/models/csv_export.dart' as _iunr166o;
import 'features/reporting/models/report.dart' as _i5t961i9;
import 'features/reporting/models/tutor_leaderboard_entry.dart' as _ihsnkixi;
import 'features/storage/models/presigned_url_response.dart' as _i67zsl3t;
import 'features/storage/models/storage_response.dart' as _iabmyljl;
import 'features/tutor/models/tutor_application_request.dart' as _i53im2ri;
import 'features/tutor/models/tutor_application_result.dart' as _i5tole5j;
import 'features/tutor/models/tutor_slot_option.dart' as _i3tfg0sf;
import 'features/tutor/models/tutor_subject_option.dart' as _ic4tqu40;
import 'features/tutor_management/models/application_status.dart' as _ipr3b0fc;
import 'features/tutor_management/models/kyc_status.dart' as _i2tgup2p;
import 'features/tutor_management/models/pnd_state.dart' as _iijx3w19;
import 'features/tutor_management/models/tutor_application.dart' as _ibhw8vc6;
import 'features/tutor_management/models/tutor_earning.dart' as _i5cacf68;
import 'features/tutor_management/models/tutor_earnings_summary.dart'
    as _i00sjas1;
import 'features/tutor_management/models/tutor_offer.dart' as _i0zfrlzt;
import 'features/tutor_management/models/withdrawal_result.dart' as _i3a0j25m;
import 'features/tutor_management/models/withdrawal_status.dart' as _iejtmec7;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'features/admin/models/audit_log_entry.dart';
export 'features/admin/models/discount_decision.dart';
export 'features/admin/models/managed_user.dart';
export 'features/admin/models/platform_settings.dart';
export 'features/admin/models/sub_agent_grant.dart';
export 'features/admin/models/user_list_response.dart';
export 'features/admin/models/user_status.dart';
export 'features/agent/models/agent_application_request.dart';
export 'features/agent/models/agent_application_result.dart';
export 'features/agent/models/agent_seat_tier.dart';
export 'features/agent/models/agent_subject_option.dart';
export 'features/assessment/models/cycle_progress.dart';
export 'features/assessment/models/take_home_assign_request.dart';
export 'features/assessment/models/take_home_detail.dart';
export 'features/assessment/models/take_home_question.dart';
export 'features/assessment/models/take_home_submission.dart';
export 'features/auth/models/login_request.dart';
export 'features/auth/models/login_result.dart';
export 'features/auth/models/user_profile.dart';
export 'features/auth/models/user_role.dart';
export 'features/curriculum/models/curriculum_plan.dart';
export 'features/curriculum/models/curriculum_track.dart';
export 'features/curriculum/models/topic.dart';
export 'features/curriculum/models/topic_node.dart';
export 'features/demo/models/demo_assessment_view.dart';
export 'features/demo/models/demo_booking.dart';
export 'features/demo/models/demo_slot.dart';
export 'features/demo/models/demo_subject.dart';
export 'features/demo/models/demo_tutor.dart';
export 'features/demo/models/demo_tutor_reason.dart';
export 'features/demo/models/demo_ward.dart';
export 'features/enrollment/models/attendance_status.dart';
export 'features/enrollment/models/cycle.dart';
export 'features/enrollment/models/cycle_locked_exception.dart';
export 'features/enrollment/models/cycle_status.dart';
export 'features/enrollment/models/enrollment.dart';
export 'features/enrollment/models/enrollment_list_response.dart';
export 'features/enrollment/models/enrollment_offer.dart';
export 'features/enrollment/models/enrollment_status.dart';
export 'features/enrollment/models/offer_status.dart';
export 'features/enrollment/models/reschedule_request.dart';
export 'features/enrollment/models/reschedule_status.dart';
export 'features/enrollment/models/session_attendance.dart';
export 'features/enrollment/models/subject_line.dart';
export 'features/home/models/class_session.dart';
export 'features/home/models/course_list_response.dart';
export 'features/home/models/course_summary.dart';
export 'features/home/models/session_list_response.dart';
export 'features/home/models/session_status.dart';
export 'features/home/models/session_status_counts.dart';
export 'features/home/models/take_home.dart';
export 'features/home/models/take_home_counts.dart';
export 'features/home/models/take_home_list_response.dart';
export 'features/home/models/take_home_status.dart';
export 'features/home/models/take_home_type.dart';
export 'features/home/models/transaction_type.dart';
export 'features/home/models/tutor_earnings_response.dart';
export 'features/home/models/tutor_schedule_response.dart';
export 'features/home/models/tutor_session_list_response.dart';
export 'features/home/models/tutor_student.dart';
export 'features/home/models/tutor_student_list_response.dart';
export 'features/home/models/wallet.dart';
export 'features/home/models/wallet_transaction.dart';
export 'features/kyc/models/bank_details.dart';
export 'features/kyc/models/compliance_log_entry.dart';
export 'features/kyc/models/kyc_submission.dart';
export 'features/ledger/models/ledger_account.dart';
export 'features/ledger/models/ledger_direction.dart';
export 'features/ledger/models/ledger_entry.dart';
export 'features/ledger/models/ledger_posting.dart';
export 'features/ledger/models/ledger_summary.dart';
export 'features/ledger/models/wallet_balance.dart';
export 'features/ledger/models/wallet_kind.dart';
export 'features/live/models/live_chat_message.dart';
export 'features/live/models/live_chat_request.dart';
export 'features/live/models/live_join_request.dart';
export 'features/live/models/live_participant.dart';
export 'features/live/models/live_session_info.dart';
export 'features/live/models/live_session_token.dart';
export 'features/notification/models/notification_channel.dart';
export 'features/notification/models/notification_log_entry.dart';
export 'features/notification/models/notification_preference.dart';
export 'features/notification/models/notification_status.dart';
export 'features/rating/models/rating.dart';
export 'features/rating/models/rating_summary.dart';
export 'features/rating/models/rating_target.dart';
export 'features/recording/models/recording.dart';
export 'features/recording/models/recording_list_response.dart';
export 'features/recording/models/recording_policy.dart';
export 'features/recording/models/recording_status.dart';
export 'features/reporting/models/csv_export.dart';
export 'features/reporting/models/report.dart';
export 'features/reporting/models/tutor_leaderboard_entry.dart';
export 'features/storage/models/presigned_url_response.dart';
export 'features/storage/models/storage_response.dart';
export 'features/tutor/models/tutor_application_request.dart';
export 'features/tutor/models/tutor_application_result.dart';
export 'features/tutor/models/tutor_slot_option.dart';
export 'features/tutor/models/tutor_subject_option.dart';
export 'features/tutor_management/models/application_status.dart';
export 'features/tutor_management/models/kyc_status.dart';
export 'features/tutor_management/models/pnd_state.dart';
export 'features/tutor_management/models/tutor_application.dart';
export 'features/tutor_management/models/tutor_earning.dart';
export 'features/tutor_management/models/tutor_earnings_summary.dart';
export 'features/tutor_management/models/tutor_offer.dart';
export 'features/tutor_management/models/withdrawal_result.dart';
export 'features/tutor_management/models/withdrawal_status.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ia3qbovf.AuditLogEntry) {
      return _ia3qbovf.AuditLogEntry.fromJson(data) as T;
    }
    if (t == _imn10qiy.DiscountDecision) {
      return _imn10qiy.DiscountDecision.fromJson(data) as T;
    }
    if (t == _i9dsdw9y.ManagedUser) {
      return _i9dsdw9y.ManagedUser.fromJson(data) as T;
    }
    if (t == _ipuz009w.PlatformSettings) {
      return _ipuz009w.PlatformSettings.fromJson(data) as T;
    }
    if (t == _ibr9t7qm.SubAgentGrant) {
      return _ibr9t7qm.SubAgentGrant.fromJson(data) as T;
    }
    if (t == _ianu7zq1.UserListResponse) {
      return _ianu7zq1.UserListResponse.fromJson(data) as T;
    }
    if (t == _izjn2r03.UserStatus) {
      return _izjn2r03.UserStatus.fromJson(data) as T;
    }
    if (t == _ixkygguu.AgentApplicationRequest) {
      return _ixkygguu.AgentApplicationRequest.fromJson(data) as T;
    }
    if (t == _i8blkfv7.AgentApplicationResult) {
      return _i8blkfv7.AgentApplicationResult.fromJson(data) as T;
    }
    if (t == _iew8oidq.AgentSeatTier) {
      return _iew8oidq.AgentSeatTier.fromJson(data) as T;
    }
    if (t == _i296sf7p.AgentSubjectOption) {
      return _i296sf7p.AgentSubjectOption.fromJson(data) as T;
    }
    if (t == _iax7f0cx.CycleProgress) {
      return _iax7f0cx.CycleProgress.fromJson(data) as T;
    }
    if (t == _iau1sbjm.TakeHomeAssignRequest) {
      return _iau1sbjm.TakeHomeAssignRequest.fromJson(data) as T;
    }
    if (t == _i0jqk96y.TakeHomeDetail) {
      return _i0jqk96y.TakeHomeDetail.fromJson(data) as T;
    }
    if (t == _i58omcvk.TakeHomeQuestion) {
      return _i58omcvk.TakeHomeQuestion.fromJson(data) as T;
    }
    if (t == _icx3inmw.TakeHomeSubmission) {
      return _icx3inmw.TakeHomeSubmission.fromJson(data) as T;
    }
    if (t == _i95g2jxx.LoginRequest) {
      return _i95g2jxx.LoginRequest.fromJson(data) as T;
    }
    if (t == _inaxhzv8.LoginResult) {
      return _inaxhzv8.LoginResult.fromJson(data) as T;
    }
    if (t == _ismk73gt.UserProfile) {
      return _ismk73gt.UserProfile.fromJson(data) as T;
    }
    if (t == _ibzm4nkn.UserRole) {
      return _ibzm4nkn.UserRole.fromJson(data) as T;
    }
    if (t == _izp1x4z5.CurriculumPlan) {
      return _izp1x4z5.CurriculumPlan.fromJson(data) as T;
    }
    if (t == _ih7al68x.CurriculumTrack) {
      return _ih7al68x.CurriculumTrack.fromJson(data) as T;
    }
    if (t == _ivxoksk9.Topic) {
      return _ivxoksk9.Topic.fromJson(data) as T;
    }
    if (t == _i5t2yaar.TopicNode) {
      return _i5t2yaar.TopicNode.fromJson(data) as T;
    }
    if (t == _i8disqq0.DemoAssessmentView) {
      return _i8disqq0.DemoAssessmentView.fromJson(data) as T;
    }
    if (t == _i170oo69.DemoBooking) {
      return _i170oo69.DemoBooking.fromJson(data) as T;
    }
    if (t == _izmkndlx.DemoSlot) {
      return _izmkndlx.DemoSlot.fromJson(data) as T;
    }
    if (t == _idgvylmn.DemoSubject) {
      return _idgvylmn.DemoSubject.fromJson(data) as T;
    }
    if (t == _ibnar2xq.DemoTutor) {
      return _ibnar2xq.DemoTutor.fromJson(data) as T;
    }
    if (t == _iutbwxrp.DemoTutorReason) {
      return _iutbwxrp.DemoTutorReason.fromJson(data) as T;
    }
    if (t == _i9guv6qf.DemoWard) {
      return _i9guv6qf.DemoWard.fromJson(data) as T;
    }
    if (t == _ia1eqzav.AttendanceStatus) {
      return _ia1eqzav.AttendanceStatus.fromJson(data) as T;
    }
    if (t == _i6l7fu3g.Cycle) {
      return _i6l7fu3g.Cycle.fromJson(data) as T;
    }
    if (t == _i9ldti0e.CycleLockedException) {
      return _i9ldti0e.CycleLockedException.fromJson(data) as T;
    }
    if (t == _ik3nc7hc.CycleStatus) {
      return _ik3nc7hc.CycleStatus.fromJson(data) as T;
    }
    if (t == _i0ntauqp.Enrollment) {
      return _i0ntauqp.Enrollment.fromJson(data) as T;
    }
    if (t == _iz5dadui.EnrollmentListResponse) {
      return _iz5dadui.EnrollmentListResponse.fromJson(data) as T;
    }
    if (t == _il9pcgug.EnrollmentOffer) {
      return _il9pcgug.EnrollmentOffer.fromJson(data) as T;
    }
    if (t == _iinno5us.EnrollmentStatus) {
      return _iinno5us.EnrollmentStatus.fromJson(data) as T;
    }
    if (t == _id4wsfid.OfferStatus) {
      return _id4wsfid.OfferStatus.fromJson(data) as T;
    }
    if (t == _iy4d5vhe.RescheduleRequest) {
      return _iy4d5vhe.RescheduleRequest.fromJson(data) as T;
    }
    if (t == _i5du1p77.RescheduleStatus) {
      return _i5du1p77.RescheduleStatus.fromJson(data) as T;
    }
    if (t == _ionribax.SessionAttendance) {
      return _ionribax.SessionAttendance.fromJson(data) as T;
    }
    if (t == _iil0zk9g.SubjectLine) {
      return _iil0zk9g.SubjectLine.fromJson(data) as T;
    }
    if (t == _ioermhj5.ClassSession) {
      return _ioermhj5.ClassSession.fromJson(data) as T;
    }
    if (t == _ijlakur3.CourseListResponse) {
      return _ijlakur3.CourseListResponse.fromJson(data) as T;
    }
    if (t == _ibsfyvfu.CourseSummary) {
      return _ibsfyvfu.CourseSummary.fromJson(data) as T;
    }
    if (t == _i2ymty9v.SessionListResponse) {
      return _i2ymty9v.SessionListResponse.fromJson(data) as T;
    }
    if (t == _igzr0pdk.SessionStatus) {
      return _igzr0pdk.SessionStatus.fromJson(data) as T;
    }
    if (t == _iobsnmn6.SessionStatusCounts) {
      return _iobsnmn6.SessionStatusCounts.fromJson(data) as T;
    }
    if (t == _if8f1ppr.TakeHome) {
      return _if8f1ppr.TakeHome.fromJson(data) as T;
    }
    if (t == _id5ft23e.TakeHomeCounts) {
      return _id5ft23e.TakeHomeCounts.fromJson(data) as T;
    }
    if (t == _ilctnhn0.TakeHomeListResponse) {
      return _ilctnhn0.TakeHomeListResponse.fromJson(data) as T;
    }
    if (t == _irek532s.TakeHomeStatus) {
      return _irek532s.TakeHomeStatus.fromJson(data) as T;
    }
    if (t == _ip7wxul8.TakeHomeType) {
      return _ip7wxul8.TakeHomeType.fromJson(data) as T;
    }
    if (t == _i7q2fv40.TransactionType) {
      return _i7q2fv40.TransactionType.fromJson(data) as T;
    }
    if (t == _iy1liwpx.TutorEarningsResponse) {
      return _iy1liwpx.TutorEarningsResponse.fromJson(data) as T;
    }
    if (t == _i1xcbx51.TutorScheduleResponse) {
      return _i1xcbx51.TutorScheduleResponse.fromJson(data) as T;
    }
    if (t == _ijf7irk2.TutorSessionListResponse) {
      return _ijf7irk2.TutorSessionListResponse.fromJson(data) as T;
    }
    if (t == _ii2zclbg.TutorStudent) {
      return _ii2zclbg.TutorStudent.fromJson(data) as T;
    }
    if (t == _ilvmchbw.TutorStudentListResponse) {
      return _ilvmchbw.TutorStudentListResponse.fromJson(data) as T;
    }
    if (t == _ia432c4l.Wallet) {
      return _ia432c4l.Wallet.fromJson(data) as T;
    }
    if (t == _izby2yu8.WalletTransaction) {
      return _izby2yu8.WalletTransaction.fromJson(data) as T;
    }
    if (t == _ie6q8ijn.BankDetails) {
      return _ie6q8ijn.BankDetails.fromJson(data) as T;
    }
    if (t == _iuh0bkq3.ComplianceLogEntry) {
      return _iuh0bkq3.ComplianceLogEntry.fromJson(data) as T;
    }
    if (t == _i1t93d5i.KycSubmission) {
      return _i1t93d5i.KycSubmission.fromJson(data) as T;
    }
    if (t == _iv8d7rug.LedgerAccount) {
      return _iv8d7rug.LedgerAccount.fromJson(data) as T;
    }
    if (t == _ijk0i9dt.LedgerDirection) {
      return _ijk0i9dt.LedgerDirection.fromJson(data) as T;
    }
    if (t == _ijoxbek2.LedgerEntry) {
      return _ijoxbek2.LedgerEntry.fromJson(data) as T;
    }
    if (t == _ifa2ywel.LedgerPosting) {
      return _ifa2ywel.LedgerPosting.fromJson(data) as T;
    }
    if (t == _iv71ls99.LedgerSummary) {
      return _iv71ls99.LedgerSummary.fromJson(data) as T;
    }
    if (t == _iq0yp2m5.WalletBalance) {
      return _iq0yp2m5.WalletBalance.fromJson(data) as T;
    }
    if (t == _iwz3nsol.WalletKind) {
      return _iwz3nsol.WalletKind.fromJson(data) as T;
    }
    if (t == _iz8pipni.LiveChatMessage) {
      return _iz8pipni.LiveChatMessage.fromJson(data) as T;
    }
    if (t == _iclq7rq5.LiveChatRequest) {
      return _iclq7rq5.LiveChatRequest.fromJson(data) as T;
    }
    if (t == _iss4t8tq.LiveJoinRequest) {
      return _iss4t8tq.LiveJoinRequest.fromJson(data) as T;
    }
    if (t == _iazptsjq.LiveParticipant) {
      return _iazptsjq.LiveParticipant.fromJson(data) as T;
    }
    if (t == _iih2g80c.LiveSessionInfo) {
      return _iih2g80c.LiveSessionInfo.fromJson(data) as T;
    }
    if (t == _if466re2.LiveSessionToken) {
      return _if466re2.LiveSessionToken.fromJson(data) as T;
    }
    if (t == _iri3s2r9.NotificationChannel) {
      return _iri3s2r9.NotificationChannel.fromJson(data) as T;
    }
    if (t == _ic8n1r9g.NotificationLogEntry) {
      return _ic8n1r9g.NotificationLogEntry.fromJson(data) as T;
    }
    if (t == _idfq597b.NotificationPreference) {
      return _idfq597b.NotificationPreference.fromJson(data) as T;
    }
    if (t == _ih4bz2fb.NotificationStatus) {
      return _ih4bz2fb.NotificationStatus.fromJson(data) as T;
    }
    if (t == _i4kg7j8t.Rating) {
      return _i4kg7j8t.Rating.fromJson(data) as T;
    }
    if (t == _ii1hncgn.RatingSummary) {
      return _ii1hncgn.RatingSummary.fromJson(data) as T;
    }
    if (t == _iqsem742.RatingTarget) {
      return _iqsem742.RatingTarget.fromJson(data) as T;
    }
    if (t == _i5xwnemy.Recording) {
      return _i5xwnemy.Recording.fromJson(data) as T;
    }
    if (t == _il69bd30.RecordingListResponse) {
      return _il69bd30.RecordingListResponse.fromJson(data) as T;
    }
    if (t == _ia7zywde.RecordingPolicy) {
      return _ia7zywde.RecordingPolicy.fromJson(data) as T;
    }
    if (t == _i0k5itu1.RecordingStatus) {
      return _i0k5itu1.RecordingStatus.fromJson(data) as T;
    }
    if (t == _iunr166o.CsvExport) {
      return _iunr166o.CsvExport.fromJson(data) as T;
    }
    if (t == _i5t961i9.Report) {
      return _i5t961i9.Report.fromJson(data) as T;
    }
    if (t == _ihsnkixi.TutorLeaderboardEntry) {
      return _ihsnkixi.TutorLeaderboardEntry.fromJson(data) as T;
    }
    if (t == _i67zsl3t.PresignedUrlResponse) {
      return _i67zsl3t.PresignedUrlResponse.fromJson(data) as T;
    }
    if (t == _iabmyljl.StorageResponse) {
      return _iabmyljl.StorageResponse.fromJson(data) as T;
    }
    if (t == _i53im2ri.TutorApplicationRequest) {
      return _i53im2ri.TutorApplicationRequest.fromJson(data) as T;
    }
    if (t == _i5tole5j.TutorApplicationResult) {
      return _i5tole5j.TutorApplicationResult.fromJson(data) as T;
    }
    if (t == _i3tfg0sf.TutorSlotOption) {
      return _i3tfg0sf.TutorSlotOption.fromJson(data) as T;
    }
    if (t == _ic4tqu40.TutorSubjectOption) {
      return _ic4tqu40.TutorSubjectOption.fromJson(data) as T;
    }
    if (t == _ipr3b0fc.ApplicationStatus) {
      return _ipr3b0fc.ApplicationStatus.fromJson(data) as T;
    }
    if (t == _i2tgup2p.KycStatus) {
      return _i2tgup2p.KycStatus.fromJson(data) as T;
    }
    if (t == _iijx3w19.PndState) {
      return _iijx3w19.PndState.fromJson(data) as T;
    }
    if (t == _ibhw8vc6.TutorApplication) {
      return _ibhw8vc6.TutorApplication.fromJson(data) as T;
    }
    if (t == _i5cacf68.TutorEarning) {
      return _i5cacf68.TutorEarning.fromJson(data) as T;
    }
    if (t == _i00sjas1.TutorEarningsSummary) {
      return _i00sjas1.TutorEarningsSummary.fromJson(data) as T;
    }
    if (t == _i0zfrlzt.TutorOffer) {
      return _i0zfrlzt.TutorOffer.fromJson(data) as T;
    }
    if (t == _i3a0j25m.WithdrawalResult) {
      return _i3a0j25m.WithdrawalResult.fromJson(data) as T;
    }
    if (t == _iejtmec7.WithdrawalStatus) {
      return _iejtmec7.WithdrawalStatus.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_ia3qbovf.AuditLogEntry?>()) {
      return (data != null ? _ia3qbovf.AuditLogEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imn10qiy.DiscountDecision?>()) {
      return (data != null ? _imn10qiy.DiscountDecision.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9dsdw9y.ManagedUser?>()) {
      return (data != null ? _i9dsdw9y.ManagedUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipuz009w.PlatformSettings?>()) {
      return (data != null ? _ipuz009w.PlatformSettings.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibr9t7qm.SubAgentGrant?>()) {
      return (data != null ? _ibr9t7qm.SubAgentGrant.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ianu7zq1.UserListResponse?>()) {
      return (data != null ? _ianu7zq1.UserListResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izjn2r03.UserStatus?>()) {
      return (data != null ? _izjn2r03.UserStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixkygguu.AgentApplicationRequest?>()) {
      return (data != null
              ? _ixkygguu.AgentApplicationRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8blkfv7.AgentApplicationResult?>()) {
      return (data != null
              ? _i8blkfv7.AgentApplicationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iew8oidq.AgentSeatTier?>()) {
      return (data != null ? _iew8oidq.AgentSeatTier.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i296sf7p.AgentSubjectOption?>()) {
      return (data != null ? _i296sf7p.AgentSubjectOption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iax7f0cx.CycleProgress?>()) {
      return (data != null ? _iax7f0cx.CycleProgress.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iau1sbjm.TakeHomeAssignRequest?>()) {
      return (data != null
              ? _iau1sbjm.TakeHomeAssignRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0jqk96y.TakeHomeDetail?>()) {
      return (data != null ? _i0jqk96y.TakeHomeDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i58omcvk.TakeHomeQuestion?>()) {
      return (data != null ? _i58omcvk.TakeHomeQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icx3inmw.TakeHomeSubmission?>()) {
      return (data != null ? _icx3inmw.TakeHomeSubmission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i95g2jxx.LoginRequest?>()) {
      return (data != null ? _i95g2jxx.LoginRequest.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inaxhzv8.LoginResult?>()) {
      return (data != null ? _inaxhzv8.LoginResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ismk73gt.UserProfile?>()) {
      return (data != null ? _ismk73gt.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibzm4nkn.UserRole?>()) {
      return (data != null ? _ibzm4nkn.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izp1x4z5.CurriculumPlan?>()) {
      return (data != null ? _izp1x4z5.CurriculumPlan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih7al68x.CurriculumTrack?>()) {
      return (data != null ? _ih7al68x.CurriculumTrack.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivxoksk9.Topic?>()) {
      return (data != null ? _ivxoksk9.Topic.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5t2yaar.TopicNode?>()) {
      return (data != null ? _i5t2yaar.TopicNode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8disqq0.DemoAssessmentView?>()) {
      return (data != null ? _i8disqq0.DemoAssessmentView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i170oo69.DemoBooking?>()) {
      return (data != null ? _i170oo69.DemoBooking.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izmkndlx.DemoSlot?>()) {
      return (data != null ? _izmkndlx.DemoSlot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idgvylmn.DemoSubject?>()) {
      return (data != null ? _idgvylmn.DemoSubject.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibnar2xq.DemoTutor?>()) {
      return (data != null ? _ibnar2xq.DemoTutor.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iutbwxrp.DemoTutorReason?>()) {
      return (data != null ? _iutbwxrp.DemoTutorReason.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9guv6qf.DemoWard?>()) {
      return (data != null ? _i9guv6qf.DemoWard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia1eqzav.AttendanceStatus?>()) {
      return (data != null ? _ia1eqzav.AttendanceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6l7fu3g.Cycle?>()) {
      return (data != null ? _i6l7fu3g.Cycle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9ldti0e.CycleLockedException?>()) {
      return (data != null
              ? _i9ldti0e.CycleLockedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ik3nc7hc.CycleStatus?>()) {
      return (data != null ? _ik3nc7hc.CycleStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0ntauqp.Enrollment?>()) {
      return (data != null ? _i0ntauqp.Enrollment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iz5dadui.EnrollmentListResponse?>()) {
      return (data != null
              ? _iz5dadui.EnrollmentListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_il9pcgug.EnrollmentOffer?>()) {
      return (data != null ? _il9pcgug.EnrollmentOffer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iinno5us.EnrollmentStatus?>()) {
      return (data != null ? _iinno5us.EnrollmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_id4wsfid.OfferStatus?>()) {
      return (data != null ? _id4wsfid.OfferStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy4d5vhe.RescheduleRequest?>()) {
      return (data != null ? _iy4d5vhe.RescheduleRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5du1p77.RescheduleStatus?>()) {
      return (data != null ? _i5du1p77.RescheduleStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ionribax.SessionAttendance?>()) {
      return (data != null ? _ionribax.SessionAttendance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iil0zk9g.SubjectLine?>()) {
      return (data != null ? _iil0zk9g.SubjectLine.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ioermhj5.ClassSession?>()) {
      return (data != null ? _ioermhj5.ClassSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijlakur3.CourseListResponse?>()) {
      return (data != null ? _ijlakur3.CourseListResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibsfyvfu.CourseSummary?>()) {
      return (data != null ? _ibsfyvfu.CourseSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2ymty9v.SessionListResponse?>()) {
      return (data != null
              ? _i2ymty9v.SessionListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igzr0pdk.SessionStatus?>()) {
      return (data != null ? _igzr0pdk.SessionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iobsnmn6.SessionStatusCounts?>()) {
      return (data != null
              ? _iobsnmn6.SessionStatusCounts.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_if8f1ppr.TakeHome?>()) {
      return (data != null ? _if8f1ppr.TakeHome.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_id5ft23e.TakeHomeCounts?>()) {
      return (data != null ? _id5ft23e.TakeHomeCounts.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilctnhn0.TakeHomeListResponse?>()) {
      return (data != null
              ? _ilctnhn0.TakeHomeListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irek532s.TakeHomeStatus?>()) {
      return (data != null ? _irek532s.TakeHomeStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip7wxul8.TakeHomeType?>()) {
      return (data != null ? _ip7wxul8.TakeHomeType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7q2fv40.TransactionType?>()) {
      return (data != null ? _i7q2fv40.TransactionType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iy1liwpx.TutorEarningsResponse?>()) {
      return (data != null
              ? _iy1liwpx.TutorEarningsResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1xcbx51.TutorScheduleResponse?>()) {
      return (data != null
              ? _i1xcbx51.TutorScheduleResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijf7irk2.TutorSessionListResponse?>()) {
      return (data != null
              ? _ijf7irk2.TutorSessionListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii2zclbg.TutorStudent?>()) {
      return (data != null ? _ii2zclbg.TutorStudent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilvmchbw.TutorStudentListResponse?>()) {
      return (data != null
              ? _ilvmchbw.TutorStudentListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia432c4l.Wallet?>()) {
      return (data != null ? _ia432c4l.Wallet.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izby2yu8.WalletTransaction?>()) {
      return (data != null ? _izby2yu8.WalletTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie6q8ijn.BankDetails?>()) {
      return (data != null ? _ie6q8ijn.BankDetails.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuh0bkq3.ComplianceLogEntry?>()) {
      return (data != null ? _iuh0bkq3.ComplianceLogEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1t93d5i.KycSubmission?>()) {
      return (data != null ? _i1t93d5i.KycSubmission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iv8d7rug.LedgerAccount?>()) {
      return (data != null ? _iv8d7rug.LedgerAccount.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijk0i9dt.LedgerDirection?>()) {
      return (data != null ? _ijk0i9dt.LedgerDirection.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijoxbek2.LedgerEntry?>()) {
      return (data != null ? _ijoxbek2.LedgerEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifa2ywel.LedgerPosting?>()) {
      return (data != null ? _ifa2ywel.LedgerPosting.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iv71ls99.LedgerSummary?>()) {
      return (data != null ? _iv71ls99.LedgerSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq0yp2m5.WalletBalance?>()) {
      return (data != null ? _iq0yp2m5.WalletBalance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwz3nsol.WalletKind?>()) {
      return (data != null ? _iwz3nsol.WalletKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iz8pipni.LiveChatMessage?>()) {
      return (data != null ? _iz8pipni.LiveChatMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iclq7rq5.LiveChatRequest?>()) {
      return (data != null ? _iclq7rq5.LiveChatRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iss4t8tq.LiveJoinRequest?>()) {
      return (data != null ? _iss4t8tq.LiveJoinRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iazptsjq.LiveParticipant?>()) {
      return (data != null ? _iazptsjq.LiveParticipant.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iih2g80c.LiveSessionInfo?>()) {
      return (data != null ? _iih2g80c.LiveSessionInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if466re2.LiveSessionToken?>()) {
      return (data != null ? _if466re2.LiveSessionToken.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iri3s2r9.NotificationChannel?>()) {
      return (data != null
              ? _iri3s2r9.NotificationChannel.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ic8n1r9g.NotificationLogEntry?>()) {
      return (data != null
              ? _ic8n1r9g.NotificationLogEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idfq597b.NotificationPreference?>()) {
      return (data != null
              ? _idfq597b.NotificationPreference.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ih4bz2fb.NotificationStatus?>()) {
      return (data != null ? _ih4bz2fb.NotificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4kg7j8t.Rating?>()) {
      return (data != null ? _i4kg7j8t.Rating.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii1hncgn.RatingSummary?>()) {
      return (data != null ? _ii1hncgn.RatingSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqsem742.RatingTarget?>()) {
      return (data != null ? _iqsem742.RatingTarget.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5xwnemy.Recording?>()) {
      return (data != null ? _i5xwnemy.Recording.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_il69bd30.RecordingListResponse?>()) {
      return (data != null
              ? _il69bd30.RecordingListResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia7zywde.RecordingPolicy?>()) {
      return (data != null ? _ia7zywde.RecordingPolicy.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0k5itu1.RecordingStatus?>()) {
      return (data != null ? _i0k5itu1.RecordingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iunr166o.CsvExport?>()) {
      return (data != null ? _iunr166o.CsvExport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5t961i9.Report?>()) {
      return (data != null ? _i5t961i9.Report.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihsnkixi.TutorLeaderboardEntry?>()) {
      return (data != null
              ? _ihsnkixi.TutorLeaderboardEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i67zsl3t.PresignedUrlResponse?>()) {
      return (data != null
              ? _i67zsl3t.PresignedUrlResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iabmyljl.StorageResponse?>()) {
      return (data != null ? _iabmyljl.StorageResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i53im2ri.TutorApplicationRequest?>()) {
      return (data != null
              ? _i53im2ri.TutorApplicationRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5tole5j.TutorApplicationResult?>()) {
      return (data != null
              ? _i5tole5j.TutorApplicationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3tfg0sf.TutorSlotOption?>()) {
      return (data != null ? _i3tfg0sf.TutorSlotOption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic4tqu40.TutorSubjectOption?>()) {
      return (data != null ? _ic4tqu40.TutorSubjectOption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipr3b0fc.ApplicationStatus?>()) {
      return (data != null ? _ipr3b0fc.ApplicationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2tgup2p.KycStatus?>()) {
      return (data != null ? _i2tgup2p.KycStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iijx3w19.PndState?>()) {
      return (data != null ? _iijx3w19.PndState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibhw8vc6.TutorApplication?>()) {
      return (data != null ? _ibhw8vc6.TutorApplication.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5cacf68.TutorEarning?>()) {
      return (data != null ? _i5cacf68.TutorEarning.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i00sjas1.TutorEarningsSummary?>()) {
      return (data != null
              ? _i00sjas1.TutorEarningsSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i0zfrlzt.TutorOffer?>()) {
      return (data != null ? _i0zfrlzt.TutorOffer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3a0j25m.WithdrawalResult?>()) {
      return (data != null ? _i3a0j25m.WithdrawalResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iejtmec7.WithdrawalStatus?>()) {
      return (data != null ? _iejtmec7.WithdrawalStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i9dsdw9y.ManagedUser>) {
      return (data as List)
              .map((e) => deserialize<_i9dsdw9y.ManagedUser>(e))
              .toList()
          as T;
    }
    if (t == List<_i58omcvk.TakeHomeQuestion>) {
      return (data as List)
              .map((e) => deserialize<_i58omcvk.TakeHomeQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == Map<int, String>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<int>(e['k']),
                deserialize<String>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_i5t2yaar.TopicNode>) {
      return (data as List)
              .map((e) => deserialize<_i5t2yaar.TopicNode>(e))
              .toList()
          as T;
    }
    if (t == List<_iutbwxrp.DemoTutorReason>) {
      return (data as List)
              .map((e) => deserialize<_iutbwxrp.DemoTutorReason>(e))
              .toList()
          as T;
    }
    if (t == List<_iil0zk9g.SubjectLine>) {
      return (data as List)
              .map((e) => deserialize<_iil0zk9g.SubjectLine>(e))
              .toList()
          as T;
    }
    if (t == List<_i0ntauqp.Enrollment>) {
      return (data as List)
              .map((e) => deserialize<_i0ntauqp.Enrollment>(e))
              .toList()
          as T;
    }
    if (t == List<_ibsfyvfu.CourseSummary>) {
      return (data as List)
              .map((e) => deserialize<_ibsfyvfu.CourseSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ioermhj5.ClassSession>) {
      return (data as List)
              .map((e) => deserialize<_ioermhj5.ClassSession>(e))
              .toList()
          as T;
    }
    if (t == List<_if8f1ppr.TakeHome>) {
      return (data as List)
              .map((e) => deserialize<_if8f1ppr.TakeHome>(e))
              .toList()
          as T;
    }
    if (t == List<_ii2zclbg.TutorStudent>) {
      return (data as List)
              .map((e) => deserialize<_ii2zclbg.TutorStudent>(e))
              .toList()
          as T;
    }
    if (t == List<_izby2yu8.WalletTransaction>) {
      return (data as List)
              .map((e) => deserialize<_izby2yu8.WalletTransaction>(e))
              .toList()
          as T;
    }
    if (t == List<_ifa2ywel.LedgerPosting>) {
      return (data as List)
              .map((e) => deserialize<_ifa2ywel.LedgerPosting>(e))
              .toList()
          as T;
    }
    if (t == List<_iq0yp2m5.WalletBalance>) {
      return (data as List)
              .map((e) => deserialize<_iq0yp2m5.WalletBalance>(e))
              .toList()
          as T;
    }
    if (t == List<_ijoxbek2.LedgerEntry>) {
      return (data as List)
              .map((e) => deserialize<_ijoxbek2.LedgerEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i5xwnemy.Recording>) {
      return (data as List)
              .map((e) => deserialize<_i5xwnemy.Recording>(e))
              .toList()
          as T;
    }
    if (t == List<_ihsnkixi.TutorLeaderboardEntry>) {
      return (data as List)
              .map((e) => deserialize<_ihsnkixi.TutorLeaderboardEntry>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ihsnkixi.TutorLeaderboardEntry>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ihsnkixi.TutorLeaderboardEntry>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i5cacf68.TutorEarning>) {
      return (data as List)
              .map((e) => deserialize<_i5cacf68.TutorEarning>(e))
              .toList()
          as T;
    }
    if (t == List<_isg0hs0q.AuditLogEntry>) {
      return (data as List)
              .map((e) => deserialize<_isg0hs0q.AuditLogEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_iz23zqw9.TutorApplication>) {
      return (data as List)
              .map((e) => deserialize<_iz23zqw9.TutorApplication>(e))
              .toList()
          as T;
    }
    if (t == List<_in9soix6.SubAgentGrant>) {
      return (data as List)
              .map((e) => deserialize<_in9soix6.SubAgentGrant>(e))
              .toList()
          as T;
    }
    if (t == List<_ivoi0h9n.AgentSubjectOption>) {
      return (data as List)
              .map((e) => deserialize<_ivoi0h9n.AgentSubjectOption>(e))
              .toList()
          as T;
    }
    if (t == List<_ie0aq5qf.AgentSeatTier>) {
      return (data as List)
              .map((e) => deserialize<_ie0aq5qf.AgentSeatTier>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i3r5e79s.TakeHome>) {
      return (data as List)
              .map((e) => deserialize<_i3r5e79s.TakeHome>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iyil0cls.Topic>) {
      return (data as List).map((e) => deserialize<_iyil0cls.Topic>(e)).toList()
          as T;
    }
    if (t == List<_ijs811ae.TopicNode>) {
      return (data as List)
              .map((e) => deserialize<_ijs811ae.TopicNode>(e))
              .toList()
          as T;
    }
    if (t == Map<int, String>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<int>(e['k']),
                deserialize<String>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_ia4f3gi1.DemoSubject>) {
      return (data as List)
              .map((e) => deserialize<_ia4f3gi1.DemoSubject>(e))
              .toList()
          as T;
    }
    if (t == List<_itifazya.DemoWard>) {
      return (data as List)
              .map((e) => deserialize<_itifazya.DemoWard>(e))
              .toList()
          as T;
    }
    if (t == List<_ick0dj92.DemoTutor>) {
      return (data as List)
              .map((e) => deserialize<_ick0dj92.DemoTutor>(e))
              .toList()
          as T;
    }
    if (t == List<_isjghmua.DemoSlot>) {
      return (data as List)
              .map((e) => deserialize<_isjghmua.DemoSlot>(e))
              .toList()
          as T;
    }
    if (t == List<_i888bn0s.Cycle>) {
      return (data as List).map((e) => deserialize<_i888bn0s.Cycle>(e)).toList()
          as T;
    }
    if (t == List<_ij8ghyml.SessionAttendance>) {
      return (data as List)
              .map((e) => deserialize<_ij8ghyml.SessionAttendance>(e))
              .toList()
          as T;
    }
    if (t == List<_imrfq3ad.ClassSession>) {
      return (data as List)
              .map((e) => deserialize<_imrfq3ad.ClassSession>(e))
              .toList()
          as T;
    }
    if (t == List<_iakx6io8.ComplianceLogEntry>) {
      return (data as List)
              .map((e) => deserialize<_iakx6io8.ComplianceLogEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_iyj4cxr4.LiveParticipant>) {
      return (data as List)
              .map((e) => deserialize<_iyj4cxr4.LiveParticipant>(e))
              .toList()
          as T;
    }
    if (t == List<_inm03gsq.LiveChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_inm03gsq.LiveChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_iirciogy.NotificationLogEntry>) {
      return (data as List)
              .map((e) => deserialize<_iirciogy.NotificationLogEntry>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == Map<String, _idt.ByteData>) {
      return (data as Map).map(
            (k, v) =>
                MapEntry(deserialize<String>(k), deserialize<_idt.ByteData>(v)),
          )
          as T;
    }
    if (t == Map<String, _ic4ffy7x.PresignedUrlResponse>) {
      return (data as Map).map(
            (k, v) => MapEntry(
              deserialize<String>(k),
              deserialize<_ic4ffy7x.PresignedUrlResponse>(v),
            ),
          )
          as T;
    }
    if (t == List<_i3okxvsy.TutorSubjectOption>) {
      return (data as List)
              .map((e) => deserialize<_i3okxvsy.TutorSubjectOption>(e))
              .toList()
          as T;
    }
    if (t == List<_ii4lbtbx.TutorSlotOption>) {
      return (data as List)
              .map((e) => deserialize<_ii4lbtbx.TutorSlotOption>(e))
              .toList()
          as T;
    }
    if (t == List<_i2y5om2g.TutorOffer>) {
      return (data as List)
              .map((e) => deserialize<_i2y5om2g.TutorOffer>(e))
              .toList()
          as T;
    }
    try {
      return _isp.Protocol().deserialize<T>(data, t);
    } on _is.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ia3qbovf.AuditLogEntry => 'AuditLogEntry',
      _imn10qiy.DiscountDecision => 'DiscountDecision',
      _i9dsdw9y.ManagedUser => 'ManagedUser',
      _ipuz009w.PlatformSettings => 'PlatformSettings',
      _ibr9t7qm.SubAgentGrant => 'SubAgentGrant',
      _ianu7zq1.UserListResponse => 'UserListResponse',
      _izjn2r03.UserStatus => 'UserStatus',
      _ixkygguu.AgentApplicationRequest => 'AgentApplicationRequest',
      _i8blkfv7.AgentApplicationResult => 'AgentApplicationResult',
      _iew8oidq.AgentSeatTier => 'AgentSeatTier',
      _i296sf7p.AgentSubjectOption => 'AgentSubjectOption',
      _iax7f0cx.CycleProgress => 'CycleProgress',
      _iau1sbjm.TakeHomeAssignRequest => 'TakeHomeAssignRequest',
      _i0jqk96y.TakeHomeDetail => 'TakeHomeDetail',
      _i58omcvk.TakeHomeQuestion => 'TakeHomeQuestion',
      _icx3inmw.TakeHomeSubmission => 'TakeHomeSubmission',
      _i95g2jxx.LoginRequest => 'LoginRequest',
      _inaxhzv8.LoginResult => 'LoginResult',
      _ismk73gt.UserProfile => 'UserProfile',
      _ibzm4nkn.UserRole => 'UserRole',
      _izp1x4z5.CurriculumPlan => 'CurriculumPlan',
      _ih7al68x.CurriculumTrack => 'CurriculumTrack',
      _ivxoksk9.Topic => 'Topic',
      _i5t2yaar.TopicNode => 'TopicNode',
      _i8disqq0.DemoAssessmentView => 'DemoAssessmentView',
      _i170oo69.DemoBooking => 'DemoBooking',
      _izmkndlx.DemoSlot => 'DemoSlot',
      _idgvylmn.DemoSubject => 'DemoSubject',
      _ibnar2xq.DemoTutor => 'DemoTutor',
      _iutbwxrp.DemoTutorReason => 'DemoTutorReason',
      _i9guv6qf.DemoWard => 'DemoWard',
      _ia1eqzav.AttendanceStatus => 'AttendanceStatus',
      _i6l7fu3g.Cycle => 'Cycle',
      _i9ldti0e.CycleLockedException => 'CycleLockedException',
      _ik3nc7hc.CycleStatus => 'CycleStatus',
      _i0ntauqp.Enrollment => 'Enrollment',
      _iz5dadui.EnrollmentListResponse => 'EnrollmentListResponse',
      _il9pcgug.EnrollmentOffer => 'EnrollmentOffer',
      _iinno5us.EnrollmentStatus => 'EnrollmentStatus',
      _id4wsfid.OfferStatus => 'OfferStatus',
      _iy4d5vhe.RescheduleRequest => 'RescheduleRequest',
      _i5du1p77.RescheduleStatus => 'RescheduleStatus',
      _ionribax.SessionAttendance => 'SessionAttendance',
      _iil0zk9g.SubjectLine => 'SubjectLine',
      _ioermhj5.ClassSession => 'ClassSession',
      _ijlakur3.CourseListResponse => 'CourseListResponse',
      _ibsfyvfu.CourseSummary => 'CourseSummary',
      _i2ymty9v.SessionListResponse => 'SessionListResponse',
      _igzr0pdk.SessionStatus => 'SessionStatus',
      _iobsnmn6.SessionStatusCounts => 'SessionStatusCounts',
      _if8f1ppr.TakeHome => 'TakeHome',
      _id5ft23e.TakeHomeCounts => 'TakeHomeCounts',
      _ilctnhn0.TakeHomeListResponse => 'TakeHomeListResponse',
      _irek532s.TakeHomeStatus => 'TakeHomeStatus',
      _ip7wxul8.TakeHomeType => 'TakeHomeType',
      _i7q2fv40.TransactionType => 'TransactionType',
      _iy1liwpx.TutorEarningsResponse => 'TutorEarningsResponse',
      _i1xcbx51.TutorScheduleResponse => 'TutorScheduleResponse',
      _ijf7irk2.TutorSessionListResponse => 'TutorSessionListResponse',
      _ii2zclbg.TutorStudent => 'TutorStudent',
      _ilvmchbw.TutorStudentListResponse => 'TutorStudentListResponse',
      _ia432c4l.Wallet => 'Wallet',
      _izby2yu8.WalletTransaction => 'WalletTransaction',
      _ie6q8ijn.BankDetails => 'BankDetails',
      _iuh0bkq3.ComplianceLogEntry => 'ComplianceLogEntry',
      _i1t93d5i.KycSubmission => 'KycSubmission',
      _iv8d7rug.LedgerAccount => 'LedgerAccount',
      _ijk0i9dt.LedgerDirection => 'LedgerDirection',
      _ijoxbek2.LedgerEntry => 'LedgerEntry',
      _ifa2ywel.LedgerPosting => 'LedgerPosting',
      _iv71ls99.LedgerSummary => 'LedgerSummary',
      _iq0yp2m5.WalletBalance => 'WalletBalance',
      _iwz3nsol.WalletKind => 'WalletKind',
      _iz8pipni.LiveChatMessage => 'LiveChatMessage',
      _iclq7rq5.LiveChatRequest => 'LiveChatRequest',
      _iss4t8tq.LiveJoinRequest => 'LiveJoinRequest',
      _iazptsjq.LiveParticipant => 'LiveParticipant',
      _iih2g80c.LiveSessionInfo => 'LiveSessionInfo',
      _if466re2.LiveSessionToken => 'LiveSessionToken',
      _iri3s2r9.NotificationChannel => 'NotificationChannel',
      _ic8n1r9g.NotificationLogEntry => 'NotificationLogEntry',
      _idfq597b.NotificationPreference => 'NotificationPreference',
      _ih4bz2fb.NotificationStatus => 'NotificationStatus',
      _i4kg7j8t.Rating => 'Rating',
      _ii1hncgn.RatingSummary => 'RatingSummary',
      _iqsem742.RatingTarget => 'RatingTarget',
      _i5xwnemy.Recording => 'Recording',
      _il69bd30.RecordingListResponse => 'RecordingListResponse',
      _ia7zywde.RecordingPolicy => 'RecordingPolicy',
      _i0k5itu1.RecordingStatus => 'RecordingStatus',
      _iunr166o.CsvExport => 'CsvExport',
      _i5t961i9.Report => 'Report',
      _ihsnkixi.TutorLeaderboardEntry => 'TutorLeaderboardEntry',
      _i67zsl3t.PresignedUrlResponse => 'PresignedUrlResponse',
      _iabmyljl.StorageResponse => 'StorageResponse',
      _i53im2ri.TutorApplicationRequest => 'TutorApplicationRequest',
      _i5tole5j.TutorApplicationResult => 'TutorApplicationResult',
      _i3tfg0sf.TutorSlotOption => 'TutorSlotOption',
      _ic4tqu40.TutorSubjectOption => 'TutorSubjectOption',
      _ipr3b0fc.ApplicationStatus => 'ApplicationStatus',
      _i2tgup2p.KycStatus => 'KycStatus',
      _iijx3w19.PndState => 'PndState',
      _ibhw8vc6.TutorApplication => 'TutorApplication',
      _i5cacf68.TutorEarning => 'TutorEarning',
      _i00sjas1.TutorEarningsSummary => 'TutorEarningsSummary',
      _i0zfrlzt.TutorOffer => 'TutorOffer',
      _i3a0j25m.WithdrawalResult => 'WithdrawalResult',
      _iejtmec7.WithdrawalStatus => 'WithdrawalStatus',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('learnease.', '');
    }

    switch (data) {
      case _ia3qbovf.AuditLogEntry():
        return 'AuditLogEntry';
      case _imn10qiy.DiscountDecision():
        return 'DiscountDecision';
      case _i9dsdw9y.ManagedUser():
        return 'ManagedUser';
      case _ipuz009w.PlatformSettings():
        return 'PlatformSettings';
      case _ibr9t7qm.SubAgentGrant():
        return 'SubAgentGrant';
      case _ianu7zq1.UserListResponse():
        return 'UserListResponse';
      case _izjn2r03.UserStatus():
        return 'UserStatus';
      case _ixkygguu.AgentApplicationRequest():
        return 'AgentApplicationRequest';
      case _i8blkfv7.AgentApplicationResult():
        return 'AgentApplicationResult';
      case _iew8oidq.AgentSeatTier():
        return 'AgentSeatTier';
      case _i296sf7p.AgentSubjectOption():
        return 'AgentSubjectOption';
      case _iax7f0cx.CycleProgress():
        return 'CycleProgress';
      case _iau1sbjm.TakeHomeAssignRequest():
        return 'TakeHomeAssignRequest';
      case _i0jqk96y.TakeHomeDetail():
        return 'TakeHomeDetail';
      case _i58omcvk.TakeHomeQuestion():
        return 'TakeHomeQuestion';
      case _icx3inmw.TakeHomeSubmission():
        return 'TakeHomeSubmission';
      case _i95g2jxx.LoginRequest():
        return 'LoginRequest';
      case _inaxhzv8.LoginResult():
        return 'LoginResult';
      case _ismk73gt.UserProfile():
        return 'UserProfile';
      case _ibzm4nkn.UserRole():
        return 'UserRole';
      case _izp1x4z5.CurriculumPlan():
        return 'CurriculumPlan';
      case _ih7al68x.CurriculumTrack():
        return 'CurriculumTrack';
      case _ivxoksk9.Topic():
        return 'Topic';
      case _i5t2yaar.TopicNode():
        return 'TopicNode';
      case _i8disqq0.DemoAssessmentView():
        return 'DemoAssessmentView';
      case _i170oo69.DemoBooking():
        return 'DemoBooking';
      case _izmkndlx.DemoSlot():
        return 'DemoSlot';
      case _idgvylmn.DemoSubject():
        return 'DemoSubject';
      case _ibnar2xq.DemoTutor():
        return 'DemoTutor';
      case _iutbwxrp.DemoTutorReason():
        return 'DemoTutorReason';
      case _i9guv6qf.DemoWard():
        return 'DemoWard';
      case _ia1eqzav.AttendanceStatus():
        return 'AttendanceStatus';
      case _i6l7fu3g.Cycle():
        return 'Cycle';
      case _i9ldti0e.CycleLockedException():
        return 'CycleLockedException';
      case _ik3nc7hc.CycleStatus():
        return 'CycleStatus';
      case _i0ntauqp.Enrollment():
        return 'Enrollment';
      case _iz5dadui.EnrollmentListResponse():
        return 'EnrollmentListResponse';
      case _il9pcgug.EnrollmentOffer():
        return 'EnrollmentOffer';
      case _iinno5us.EnrollmentStatus():
        return 'EnrollmentStatus';
      case _id4wsfid.OfferStatus():
        return 'OfferStatus';
      case _iy4d5vhe.RescheduleRequest():
        return 'RescheduleRequest';
      case _i5du1p77.RescheduleStatus():
        return 'RescheduleStatus';
      case _ionribax.SessionAttendance():
        return 'SessionAttendance';
      case _iil0zk9g.SubjectLine():
        return 'SubjectLine';
      case _ioermhj5.ClassSession():
        return 'ClassSession';
      case _ijlakur3.CourseListResponse():
        return 'CourseListResponse';
      case _ibsfyvfu.CourseSummary():
        return 'CourseSummary';
      case _i2ymty9v.SessionListResponse():
        return 'SessionListResponse';
      case _igzr0pdk.SessionStatus():
        return 'SessionStatus';
      case _iobsnmn6.SessionStatusCounts():
        return 'SessionStatusCounts';
      case _if8f1ppr.TakeHome():
        return 'TakeHome';
      case _id5ft23e.TakeHomeCounts():
        return 'TakeHomeCounts';
      case _ilctnhn0.TakeHomeListResponse():
        return 'TakeHomeListResponse';
      case _irek532s.TakeHomeStatus():
        return 'TakeHomeStatus';
      case _ip7wxul8.TakeHomeType():
        return 'TakeHomeType';
      case _i7q2fv40.TransactionType():
        return 'TransactionType';
      case _iy1liwpx.TutorEarningsResponse():
        return 'TutorEarningsResponse';
      case _i1xcbx51.TutorScheduleResponse():
        return 'TutorScheduleResponse';
      case _ijf7irk2.TutorSessionListResponse():
        return 'TutorSessionListResponse';
      case _ii2zclbg.TutorStudent():
        return 'TutorStudent';
      case _ilvmchbw.TutorStudentListResponse():
        return 'TutorStudentListResponse';
      case _ia432c4l.Wallet():
        return 'Wallet';
      case _izby2yu8.WalletTransaction():
        return 'WalletTransaction';
      case _ie6q8ijn.BankDetails():
        return 'BankDetails';
      case _iuh0bkq3.ComplianceLogEntry():
        return 'ComplianceLogEntry';
      case _i1t93d5i.KycSubmission():
        return 'KycSubmission';
      case _iv8d7rug.LedgerAccount():
        return 'LedgerAccount';
      case _ijk0i9dt.LedgerDirection():
        return 'LedgerDirection';
      case _ijoxbek2.LedgerEntry():
        return 'LedgerEntry';
      case _ifa2ywel.LedgerPosting():
        return 'LedgerPosting';
      case _iv71ls99.LedgerSummary():
        return 'LedgerSummary';
      case _iq0yp2m5.WalletBalance():
        return 'WalletBalance';
      case _iwz3nsol.WalletKind():
        return 'WalletKind';
      case _iz8pipni.LiveChatMessage():
        return 'LiveChatMessage';
      case _iclq7rq5.LiveChatRequest():
        return 'LiveChatRequest';
      case _iss4t8tq.LiveJoinRequest():
        return 'LiveJoinRequest';
      case _iazptsjq.LiveParticipant():
        return 'LiveParticipant';
      case _iih2g80c.LiveSessionInfo():
        return 'LiveSessionInfo';
      case _if466re2.LiveSessionToken():
        return 'LiveSessionToken';
      case _iri3s2r9.NotificationChannel():
        return 'NotificationChannel';
      case _ic8n1r9g.NotificationLogEntry():
        return 'NotificationLogEntry';
      case _idfq597b.NotificationPreference():
        return 'NotificationPreference';
      case _ih4bz2fb.NotificationStatus():
        return 'NotificationStatus';
      case _i4kg7j8t.Rating():
        return 'Rating';
      case _ii1hncgn.RatingSummary():
        return 'RatingSummary';
      case _iqsem742.RatingTarget():
        return 'RatingTarget';
      case _i5xwnemy.Recording():
        return 'Recording';
      case _il69bd30.RecordingListResponse():
        return 'RecordingListResponse';
      case _ia7zywde.RecordingPolicy():
        return 'RecordingPolicy';
      case _i0k5itu1.RecordingStatus():
        return 'RecordingStatus';
      case _iunr166o.CsvExport():
        return 'CsvExport';
      case _i5t961i9.Report():
        return 'Report';
      case _ihsnkixi.TutorLeaderboardEntry():
        return 'TutorLeaderboardEntry';
      case _i67zsl3t.PresignedUrlResponse():
        return 'PresignedUrlResponse';
      case _iabmyljl.StorageResponse():
        return 'StorageResponse';
      case _i53im2ri.TutorApplicationRequest():
        return 'TutorApplicationRequest';
      case _i5tole5j.TutorApplicationResult():
        return 'TutorApplicationResult';
      case _i3tfg0sf.TutorSlotOption():
        return 'TutorSlotOption';
      case _ic4tqu40.TutorSubjectOption():
        return 'TutorSubjectOption';
      case _ipr3b0fc.ApplicationStatus():
        return 'ApplicationStatus';
      case _i2tgup2p.KycStatus():
        return 'KycStatus';
      case _iijx3w19.PndState():
        return 'PndState';
      case _ibhw8vc6.TutorApplication():
        return 'TutorApplication';
      case _i5cacf68.TutorEarning():
        return 'TutorEarning';
      case _i00sjas1.TutorEarningsSummary():
        return 'TutorEarningsSummary';
      case _i0zfrlzt.TutorOffer():
        return 'TutorOffer';
      case _i3a0j25m.WithdrawalResult():
        return 'WithdrawalResult';
      case _iejtmec7.WithdrawalStatus():
        return 'WithdrawalStatus';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AuditLogEntry') {
      return deserialize<_ia3qbovf.AuditLogEntry>(data['data']);
    }
    if (dataClassName == 'DiscountDecision') {
      return deserialize<_imn10qiy.DiscountDecision>(data['data']);
    }
    if (dataClassName == 'ManagedUser') {
      return deserialize<_i9dsdw9y.ManagedUser>(data['data']);
    }
    if (dataClassName == 'PlatformSettings') {
      return deserialize<_ipuz009w.PlatformSettings>(data['data']);
    }
    if (dataClassName == 'SubAgentGrant') {
      return deserialize<_ibr9t7qm.SubAgentGrant>(data['data']);
    }
    if (dataClassName == 'UserListResponse') {
      return deserialize<_ianu7zq1.UserListResponse>(data['data']);
    }
    if (dataClassName == 'UserStatus') {
      return deserialize<_izjn2r03.UserStatus>(data['data']);
    }
    if (dataClassName == 'AgentApplicationRequest') {
      return deserialize<_ixkygguu.AgentApplicationRequest>(data['data']);
    }
    if (dataClassName == 'AgentApplicationResult') {
      return deserialize<_i8blkfv7.AgentApplicationResult>(data['data']);
    }
    if (dataClassName == 'AgentSeatTier') {
      return deserialize<_iew8oidq.AgentSeatTier>(data['data']);
    }
    if (dataClassName == 'AgentSubjectOption') {
      return deserialize<_i296sf7p.AgentSubjectOption>(data['data']);
    }
    if (dataClassName == 'CycleProgress') {
      return deserialize<_iax7f0cx.CycleProgress>(data['data']);
    }
    if (dataClassName == 'TakeHomeAssignRequest') {
      return deserialize<_iau1sbjm.TakeHomeAssignRequest>(data['data']);
    }
    if (dataClassName == 'TakeHomeDetail') {
      return deserialize<_i0jqk96y.TakeHomeDetail>(data['data']);
    }
    if (dataClassName == 'TakeHomeQuestion') {
      return deserialize<_i58omcvk.TakeHomeQuestion>(data['data']);
    }
    if (dataClassName == 'TakeHomeSubmission') {
      return deserialize<_icx3inmw.TakeHomeSubmission>(data['data']);
    }
    if (dataClassName == 'LoginRequest') {
      return deserialize<_i95g2jxx.LoginRequest>(data['data']);
    }
    if (dataClassName == 'LoginResult') {
      return deserialize<_inaxhzv8.LoginResult>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ismk73gt.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ibzm4nkn.UserRole>(data['data']);
    }
    if (dataClassName == 'CurriculumPlan') {
      return deserialize<_izp1x4z5.CurriculumPlan>(data['data']);
    }
    if (dataClassName == 'CurriculumTrack') {
      return deserialize<_ih7al68x.CurriculumTrack>(data['data']);
    }
    if (dataClassName == 'Topic') {
      return deserialize<_ivxoksk9.Topic>(data['data']);
    }
    if (dataClassName == 'TopicNode') {
      return deserialize<_i5t2yaar.TopicNode>(data['data']);
    }
    if (dataClassName == 'DemoAssessmentView') {
      return deserialize<_i8disqq0.DemoAssessmentView>(data['data']);
    }
    if (dataClassName == 'DemoBooking') {
      return deserialize<_i170oo69.DemoBooking>(data['data']);
    }
    if (dataClassName == 'DemoSlot') {
      return deserialize<_izmkndlx.DemoSlot>(data['data']);
    }
    if (dataClassName == 'DemoSubject') {
      return deserialize<_idgvylmn.DemoSubject>(data['data']);
    }
    if (dataClassName == 'DemoTutor') {
      return deserialize<_ibnar2xq.DemoTutor>(data['data']);
    }
    if (dataClassName == 'DemoTutorReason') {
      return deserialize<_iutbwxrp.DemoTutorReason>(data['data']);
    }
    if (dataClassName == 'DemoWard') {
      return deserialize<_i9guv6qf.DemoWard>(data['data']);
    }
    if (dataClassName == 'AttendanceStatus') {
      return deserialize<_ia1eqzav.AttendanceStatus>(data['data']);
    }
    if (dataClassName == 'Cycle') {
      return deserialize<_i6l7fu3g.Cycle>(data['data']);
    }
    if (dataClassName == 'CycleLockedException') {
      return deserialize<_i9ldti0e.CycleLockedException>(data['data']);
    }
    if (dataClassName == 'CycleStatus') {
      return deserialize<_ik3nc7hc.CycleStatus>(data['data']);
    }
    if (dataClassName == 'Enrollment') {
      return deserialize<_i0ntauqp.Enrollment>(data['data']);
    }
    if (dataClassName == 'EnrollmentListResponse') {
      return deserialize<_iz5dadui.EnrollmentListResponse>(data['data']);
    }
    if (dataClassName == 'EnrollmentOffer') {
      return deserialize<_il9pcgug.EnrollmentOffer>(data['data']);
    }
    if (dataClassName == 'EnrollmentStatus') {
      return deserialize<_iinno5us.EnrollmentStatus>(data['data']);
    }
    if (dataClassName == 'OfferStatus') {
      return deserialize<_id4wsfid.OfferStatus>(data['data']);
    }
    if (dataClassName == 'RescheduleRequest') {
      return deserialize<_iy4d5vhe.RescheduleRequest>(data['data']);
    }
    if (dataClassName == 'RescheduleStatus') {
      return deserialize<_i5du1p77.RescheduleStatus>(data['data']);
    }
    if (dataClassName == 'SessionAttendance') {
      return deserialize<_ionribax.SessionAttendance>(data['data']);
    }
    if (dataClassName == 'SubjectLine') {
      return deserialize<_iil0zk9g.SubjectLine>(data['data']);
    }
    if (dataClassName == 'ClassSession') {
      return deserialize<_ioermhj5.ClassSession>(data['data']);
    }
    if (dataClassName == 'CourseListResponse') {
      return deserialize<_ijlakur3.CourseListResponse>(data['data']);
    }
    if (dataClassName == 'CourseSummary') {
      return deserialize<_ibsfyvfu.CourseSummary>(data['data']);
    }
    if (dataClassName == 'SessionListResponse') {
      return deserialize<_i2ymty9v.SessionListResponse>(data['data']);
    }
    if (dataClassName == 'SessionStatus') {
      return deserialize<_igzr0pdk.SessionStatus>(data['data']);
    }
    if (dataClassName == 'SessionStatusCounts') {
      return deserialize<_iobsnmn6.SessionStatusCounts>(data['data']);
    }
    if (dataClassName == 'TakeHome') {
      return deserialize<_if8f1ppr.TakeHome>(data['data']);
    }
    if (dataClassName == 'TakeHomeCounts') {
      return deserialize<_id5ft23e.TakeHomeCounts>(data['data']);
    }
    if (dataClassName == 'TakeHomeListResponse') {
      return deserialize<_ilctnhn0.TakeHomeListResponse>(data['data']);
    }
    if (dataClassName == 'TakeHomeStatus') {
      return deserialize<_irek532s.TakeHomeStatus>(data['data']);
    }
    if (dataClassName == 'TakeHomeType') {
      return deserialize<_ip7wxul8.TakeHomeType>(data['data']);
    }
    if (dataClassName == 'TransactionType') {
      return deserialize<_i7q2fv40.TransactionType>(data['data']);
    }
    if (dataClassName == 'TutorEarningsResponse') {
      return deserialize<_iy1liwpx.TutorEarningsResponse>(data['data']);
    }
    if (dataClassName == 'TutorScheduleResponse') {
      return deserialize<_i1xcbx51.TutorScheduleResponse>(data['data']);
    }
    if (dataClassName == 'TutorSessionListResponse') {
      return deserialize<_ijf7irk2.TutorSessionListResponse>(data['data']);
    }
    if (dataClassName == 'TutorStudent') {
      return deserialize<_ii2zclbg.TutorStudent>(data['data']);
    }
    if (dataClassName == 'TutorStudentListResponse') {
      return deserialize<_ilvmchbw.TutorStudentListResponse>(data['data']);
    }
    if (dataClassName == 'Wallet') {
      return deserialize<_ia432c4l.Wallet>(data['data']);
    }
    if (dataClassName == 'WalletTransaction') {
      return deserialize<_izby2yu8.WalletTransaction>(data['data']);
    }
    if (dataClassName == 'BankDetails') {
      return deserialize<_ie6q8ijn.BankDetails>(data['data']);
    }
    if (dataClassName == 'ComplianceLogEntry') {
      return deserialize<_iuh0bkq3.ComplianceLogEntry>(data['data']);
    }
    if (dataClassName == 'KycSubmission') {
      return deserialize<_i1t93d5i.KycSubmission>(data['data']);
    }
    if (dataClassName == 'LedgerAccount') {
      return deserialize<_iv8d7rug.LedgerAccount>(data['data']);
    }
    if (dataClassName == 'LedgerDirection') {
      return deserialize<_ijk0i9dt.LedgerDirection>(data['data']);
    }
    if (dataClassName == 'LedgerEntry') {
      return deserialize<_ijoxbek2.LedgerEntry>(data['data']);
    }
    if (dataClassName == 'LedgerPosting') {
      return deserialize<_ifa2ywel.LedgerPosting>(data['data']);
    }
    if (dataClassName == 'LedgerSummary') {
      return deserialize<_iv71ls99.LedgerSummary>(data['data']);
    }
    if (dataClassName == 'WalletBalance') {
      return deserialize<_iq0yp2m5.WalletBalance>(data['data']);
    }
    if (dataClassName == 'WalletKind') {
      return deserialize<_iwz3nsol.WalletKind>(data['data']);
    }
    if (dataClassName == 'LiveChatMessage') {
      return deserialize<_iz8pipni.LiveChatMessage>(data['data']);
    }
    if (dataClassName == 'LiveChatRequest') {
      return deserialize<_iclq7rq5.LiveChatRequest>(data['data']);
    }
    if (dataClassName == 'LiveJoinRequest') {
      return deserialize<_iss4t8tq.LiveJoinRequest>(data['data']);
    }
    if (dataClassName == 'LiveParticipant') {
      return deserialize<_iazptsjq.LiveParticipant>(data['data']);
    }
    if (dataClassName == 'LiveSessionInfo') {
      return deserialize<_iih2g80c.LiveSessionInfo>(data['data']);
    }
    if (dataClassName == 'LiveSessionToken') {
      return deserialize<_if466re2.LiveSessionToken>(data['data']);
    }
    if (dataClassName == 'NotificationChannel') {
      return deserialize<_iri3s2r9.NotificationChannel>(data['data']);
    }
    if (dataClassName == 'NotificationLogEntry') {
      return deserialize<_ic8n1r9g.NotificationLogEntry>(data['data']);
    }
    if (dataClassName == 'NotificationPreference') {
      return deserialize<_idfq597b.NotificationPreference>(data['data']);
    }
    if (dataClassName == 'NotificationStatus') {
      return deserialize<_ih4bz2fb.NotificationStatus>(data['data']);
    }
    if (dataClassName == 'Rating') {
      return deserialize<_i4kg7j8t.Rating>(data['data']);
    }
    if (dataClassName == 'RatingSummary') {
      return deserialize<_ii1hncgn.RatingSummary>(data['data']);
    }
    if (dataClassName == 'RatingTarget') {
      return deserialize<_iqsem742.RatingTarget>(data['data']);
    }
    if (dataClassName == 'Recording') {
      return deserialize<_i5xwnemy.Recording>(data['data']);
    }
    if (dataClassName == 'RecordingListResponse') {
      return deserialize<_il69bd30.RecordingListResponse>(data['data']);
    }
    if (dataClassName == 'RecordingPolicy') {
      return deserialize<_ia7zywde.RecordingPolicy>(data['data']);
    }
    if (dataClassName == 'RecordingStatus') {
      return deserialize<_i0k5itu1.RecordingStatus>(data['data']);
    }
    if (dataClassName == 'CsvExport') {
      return deserialize<_iunr166o.CsvExport>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_i5t961i9.Report>(data['data']);
    }
    if (dataClassName == 'TutorLeaderboardEntry') {
      return deserialize<_ihsnkixi.TutorLeaderboardEntry>(data['data']);
    }
    if (dataClassName == 'PresignedUrlResponse') {
      return deserialize<_i67zsl3t.PresignedUrlResponse>(data['data']);
    }
    if (dataClassName == 'StorageResponse') {
      return deserialize<_iabmyljl.StorageResponse>(data['data']);
    }
    if (dataClassName == 'TutorApplicationRequest') {
      return deserialize<_i53im2ri.TutorApplicationRequest>(data['data']);
    }
    if (dataClassName == 'TutorApplicationResult') {
      return deserialize<_i5tole5j.TutorApplicationResult>(data['data']);
    }
    if (dataClassName == 'TutorSlotOption') {
      return deserialize<_i3tfg0sf.TutorSlotOption>(data['data']);
    }
    if (dataClassName == 'TutorSubjectOption') {
      return deserialize<_ic4tqu40.TutorSubjectOption>(data['data']);
    }
    if (dataClassName == 'ApplicationStatus') {
      return deserialize<_ipr3b0fc.ApplicationStatus>(data['data']);
    }
    if (dataClassName == 'KycStatus') {
      return deserialize<_i2tgup2p.KycStatus>(data['data']);
    }
    if (dataClassName == 'PndState') {
      return deserialize<_iijx3w19.PndState>(data['data']);
    }
    if (dataClassName == 'TutorApplication') {
      return deserialize<_ibhw8vc6.TutorApplication>(data['data']);
    }
    if (dataClassName == 'TutorEarning') {
      return deserialize<_i5cacf68.TutorEarning>(data['data']);
    }
    if (dataClassName == 'TutorEarningsSummary') {
      return deserialize<_i00sjas1.TutorEarningsSummary>(data['data']);
    }
    if (dataClassName == 'TutorOffer') {
      return deserialize<_i0zfrlzt.TutorOffer>(data['data']);
    }
    if (dataClassName == 'WithdrawalResult') {
      return deserialize<_i3a0j25m.WithdrawalResult>(data['data']);
    }
    if (dataClassName == 'WithdrawalStatus') {
      return deserialize<_iejtmec7.WithdrawalStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _isp.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'learnease';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }

  /// Maps container types (like [List], [Map], [Set]) containing
  /// [Record]s or non-String-keyed [Map]s to their JSON representation.
  ///
  /// It should not be called for [SerializableModel] types. These
  /// handle the "[Record] in container" mapping internally already.
  ///
  /// It is only supposed to be called from generated protocol code.
  ///
  /// Returns either a `List<dynamic>` (for List, Sets, and Maps with
  /// non-String keys) or a `Map<String, dynamic>` in case the input was
  /// a `Map<String, …>`.
  Object? mapContainerToJson(Object obj) {
    if (obj is! Iterable && obj is! Map) {
      throw ArgumentError.value(
        obj,
        'obj',
        'The object to serialize should be of type List, Map, or Set',
      );
    }

    dynamic mapIfNeeded(Object? obj) {
      return switch (obj) {
        Record record => mapRecordToJson(record),
        Iterable iterable => mapContainerToJson(iterable),
        Map map => mapContainerToJson(map),
        Object? value => value,
      };
    }

    switch (obj) {
      case Map<String, dynamic>():
        return {
          for (var entry in obj.entries) entry.key: mapIfNeeded(entry.value),
        };
      case Map():
        return [
          for (var entry in obj.entries)
            {
              'k': mapIfNeeded(entry.key),
              'v': mapIfNeeded(entry.value),
            },
        ];

      case Iterable():
        return [
          for (var e in obj) mapIfNeeded(e),
        ];
    }

    return obj;
  }
}
