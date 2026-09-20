// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i52;
import 'package:flutter/material.dart' as _i53;
import 'package:learnease_client/learnease_client.dart' as _i54;
import 'package:learnease_flutter/features/authentication/pages/login_page.dart'
    as _i22;
import 'package:learnease_flutter/features/authentication/pages/sign_up_page.dart'
    as _i27;
import 'package:learnease_flutter/features/enrollment/pages/cycle_detail_page.dart'
    as _i18;
import 'package:learnease_flutter/features/enrollment/pages/enrollment_offer_page.dart'
    as _i20;
import 'package:learnease_flutter/features/homepage/pages/admin/admin_home_page.dart'
    as _i1;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_enrollments_page.dart'
    as _i4;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_home_page.dart'
    as _i5;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_leads_page.dart'
    as _i6;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_payments_page.dart'
    as _i7;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_payouts_page.dart'
    as _i8;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_reports_page.dart'
    as _i9;
import 'package:learnease_flutter/features/homepage/pages/agent/agent_tutors_page.dart'
    as _i12;
import 'package:learnease_flutter/features/homepage/pages/home_shell_page.dart'
    as _i21;
import 'package:learnease_flutter/features/homepage/pages/student/student_courses_page.dart'
    as _i30;
import 'package:learnease_flutter/features/homepage/pages/student/student_home_page.dart'
    as _i31;
import 'package:learnease_flutter/features/homepage/pages/student/student_homework_page.dart'
    as _i32;
import 'package:learnease_flutter/features/homepage/pages/student/student_today_page.dart'
    as _i33;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_classes_page.dart'
    as _i35;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_earnings_page.dart'
    as _i36;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_home_page.dart'
    as _i37;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_offers_page.dart'
    as _i39;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_schedule_page.dart'
    as _i42;
import 'package:learnease_flutter/features/homepage/pages/tutor/tutor_students_page.dart'
    as _i43;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_academy_page.dart'
    as _i2;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_contact_page.dart'
    as _i3;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_seat_page.dart'
    as _i10;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_subjects_page.dart'
    as _i11;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_wizard_shell_page.dart'
    as _i13;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_wizard_submitted_page.dart'
    as _i14;
import 'package:learnease_flutter/features/onboarding/pages/demo/booked_page.dart'
    as _i15;
import 'package:learnease_flutter/features/onboarding/pages/demo/child_subject_page.dart'
    as _i16;
import 'package:learnease_flutter/features/onboarding/pages/demo/confirm_demo_page.dart'
    as _i17;
import 'package:learnease_flutter/features/onboarding/pages/demo/demo_wizard_shell_page.dart'
    as _i19;
import 'package:learnease_flutter/features/onboarding/pages/demo/slot_page.dart'
    as _i28;
import 'package:learnease_flutter/features/onboarding/pages/demo/strengths_page.dart'
    as _i29;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_availability_page.dart'
    as _i34;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_kyc_page.dart'
    as _i38;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_pick_page.dart'
    as _i40;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_profile_page.dart'
    as _i41;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_subjects_page.dart'
    as _i44;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_wizard_shell_page.dart'
    as _i45;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_wizard_submitted_page.dart'
    as _i46;
import 'package:learnease_flutter/features/settings/pages/notifications_page.dart'
    as _i23;
import 'package:learnease_flutter/features/settings/pages/profile_page.dart'
    as _i24;
import 'package:learnease_flutter/features/settings/pages/settings_page.dart'
    as _i25;
import 'package:learnease_flutter/features/settings/pages/settings_shell_page.dart'
    as _i26;
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_board_page.dart'
    as _i47;
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_chat_page.dart'
    as _i48;
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_room_page.dart'
    as _i49;
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_shell_page.dart'
    as _i50;
import 'package:learnease_flutter/features/whiteboard/pages/whiteboard_take_home_page.dart'
    as _i51;

/// generated route for
/// [_i1.AdminHomePage]
class AdminHomeRoute extends _i52.PageRouteInfo<void> {
  const AdminHomeRoute({List<_i52.PageRouteInfo>? children})
    : super(AdminHomeRoute.name, initialChildren: children);

  static const String name = 'AdminHomeRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i1.AdminHomePage();
    },
  );
}

/// generated route for
/// [_i2.AgentAcademyPage]
class AgentAcademyRoute extends _i52.PageRouteInfo<void> {
  const AgentAcademyRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentAcademyRoute.name, initialChildren: children);

  static const String name = 'AgentAcademyRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i2.AgentAcademyPage();
    },
  );
}

/// generated route for
/// [_i3.AgentContactPage]
class AgentContactRoute extends _i52.PageRouteInfo<void> {
  const AgentContactRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentContactRoute.name, initialChildren: children);

  static const String name = 'AgentContactRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i3.AgentContactPage();
    },
  );
}

/// generated route for
/// [_i4.AgentEnrollmentsPage]
class AgentEnrollmentsRoute extends _i52.PageRouteInfo<void> {
  const AgentEnrollmentsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentEnrollmentsRoute.name, initialChildren: children);

  static const String name = 'AgentEnrollmentsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i4.AgentEnrollmentsPage();
    },
  );
}

/// generated route for
/// [_i5.AgentHomePage]
class AgentHomeRoute extends _i52.PageRouteInfo<void> {
  const AgentHomeRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentHomeRoute.name, initialChildren: children);

  static const String name = 'AgentHomeRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i5.AgentHomePage();
    },
  );
}

/// generated route for
/// [_i6.AgentLeadsPage]
class AgentLeadsRoute extends _i52.PageRouteInfo<void> {
  const AgentLeadsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentLeadsRoute.name, initialChildren: children);

  static const String name = 'AgentLeadsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i6.AgentLeadsPage();
    },
  );
}

/// generated route for
/// [_i7.AgentPaymentsPage]
class AgentPaymentsRoute extends _i52.PageRouteInfo<void> {
  const AgentPaymentsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentPaymentsRoute.name, initialChildren: children);

  static const String name = 'AgentPaymentsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i7.AgentPaymentsPage();
    },
  );
}

/// generated route for
/// [_i8.AgentPayoutsPage]
class AgentPayoutsRoute extends _i52.PageRouteInfo<void> {
  const AgentPayoutsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentPayoutsRoute.name, initialChildren: children);

  static const String name = 'AgentPayoutsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i8.AgentPayoutsPage();
    },
  );
}

/// generated route for
/// [_i9.AgentReportsPage]
class AgentReportsRoute extends _i52.PageRouteInfo<void> {
  const AgentReportsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentReportsRoute.name, initialChildren: children);

  static const String name = 'AgentReportsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i9.AgentReportsPage();
    },
  );
}

/// generated route for
/// [_i10.AgentSeatPage]
class AgentSeatRoute extends _i52.PageRouteInfo<void> {
  const AgentSeatRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentSeatRoute.name, initialChildren: children);

  static const String name = 'AgentSeatRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i10.AgentSeatPage();
    },
  );
}

/// generated route for
/// [_i11.AgentSubjectsPage]
class AgentSubjectsRoute extends _i52.PageRouteInfo<void> {
  const AgentSubjectsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentSubjectsRoute.name, initialChildren: children);

  static const String name = 'AgentSubjectsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i11.AgentSubjectsPage();
    },
  );
}

/// generated route for
/// [_i12.AgentTutorsPage]
class AgentTutorsRoute extends _i52.PageRouteInfo<void> {
  const AgentTutorsRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentTutorsRoute.name, initialChildren: children);

  static const String name = 'AgentTutorsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i12.AgentTutorsPage();
    },
  );
}

/// generated route for
/// [_i13.AgentWizardShellPage]
class AgentWizardShellRoute extends _i52.PageRouteInfo<void> {
  const AgentWizardShellRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentWizardShellRoute.name, initialChildren: children);

  static const String name = 'AgentWizardShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return _i52.WrappedRoute(child: const _i13.AgentWizardShellPage());
    },
  );
}

/// generated route for
/// [_i14.AgentWizardSubmittedPage]
class AgentWizardSubmittedRoute extends _i52.PageRouteInfo<void> {
  const AgentWizardSubmittedRoute({List<_i52.PageRouteInfo>? children})
    : super(AgentWizardSubmittedRoute.name, initialChildren: children);

  static const String name = 'AgentWizardSubmittedRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return _i52.WrappedRoute(child: const _i14.AgentWizardSubmittedPage());
    },
  );
}

/// generated route for
/// [_i15.BookedPage]
class BookedRoute extends _i52.PageRouteInfo<BookedRouteArgs> {
  BookedRoute({
    _i53.Key? key,
    required _i54.DemoBooking booking,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         BookedRoute.name,
         args: BookedRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'BookedRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookedRouteArgs>();
      return _i15.BookedPage(key: args.key, booking: args.booking);
    },
  );
}

class BookedRouteArgs {
  const BookedRouteArgs({this.key, required this.booking});

  final _i53.Key? key;

  final _i54.DemoBooking booking;

  @override
  String toString() {
    return 'BookedRouteArgs{key: $key, booking: $booking}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BookedRouteArgs) return false;
    return key == other.key && booking == other.booking;
  }

  @override
  int get hashCode => key.hashCode ^ booking.hashCode;
}

/// generated route for
/// [_i16.ChildSubjectPage]
class ChildSubjectRoute extends _i52.PageRouteInfo<void> {
  const ChildSubjectRoute({List<_i52.PageRouteInfo>? children})
    : super(ChildSubjectRoute.name, initialChildren: children);

  static const String name = 'ChildSubjectRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i16.ChildSubjectPage();
    },
  );
}

/// generated route for
/// [_i17.ConfirmDemoPage]
class ConfirmDemoRoute extends _i52.PageRouteInfo<void> {
  const ConfirmDemoRoute({List<_i52.PageRouteInfo>? children})
    : super(ConfirmDemoRoute.name, initialChildren: children);

  static const String name = 'ConfirmDemoRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i17.ConfirmDemoPage();
    },
  );
}

/// generated route for
/// [_i18.CycleDetailPage]
class CycleDetailRoute extends _i52.PageRouteInfo<CycleDetailRouteArgs> {
  CycleDetailRoute({
    _i53.Key? key,
    required String cycleId,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         CycleDetailRoute.name,
         args: CycleDetailRouteArgs(key: key, cycleId: cycleId),
         initialChildren: children,
       );

  static const String name = 'CycleDetailRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CycleDetailRouteArgs>();
      return _i18.CycleDetailPage(key: args.key, cycleId: args.cycleId);
    },
  );
}

class CycleDetailRouteArgs {
  const CycleDetailRouteArgs({this.key, required this.cycleId});

  final _i53.Key? key;

  final String cycleId;

  @override
  String toString() {
    return 'CycleDetailRouteArgs{key: $key, cycleId: $cycleId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CycleDetailRouteArgs) return false;
    return key == other.key && cycleId == other.cycleId;
  }

  @override
  int get hashCode => key.hashCode ^ cycleId.hashCode;
}

/// generated route for
/// [_i19.DemoWizardShellPage]
class DemoWizardShellRoute extends _i52.PageRouteInfo<void> {
  const DemoWizardShellRoute({List<_i52.PageRouteInfo>? children})
    : super(DemoWizardShellRoute.name, initialChildren: children);

  static const String name = 'DemoWizardShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return _i52.WrappedRoute(child: const _i19.DemoWizardShellPage());
    },
  );
}

/// generated route for
/// [_i20.EnrollmentOfferPage]
class EnrollmentOfferRoute
    extends _i52.PageRouteInfo<EnrollmentOfferRouteArgs> {
  EnrollmentOfferRoute({
    _i53.Key? key,
    required String offerId,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         EnrollmentOfferRoute.name,
         args: EnrollmentOfferRouteArgs(key: key, offerId: offerId),
         initialChildren: children,
       );

  static const String name = 'EnrollmentOfferRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EnrollmentOfferRouteArgs>();
      return _i20.EnrollmentOfferPage(key: args.key, offerId: args.offerId);
    },
  );
}

class EnrollmentOfferRouteArgs {
  const EnrollmentOfferRouteArgs({this.key, required this.offerId});

  final _i53.Key? key;

  final String offerId;

  @override
  String toString() {
    return 'EnrollmentOfferRouteArgs{key: $key, offerId: $offerId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EnrollmentOfferRouteArgs) return false;
    return key == other.key && offerId == other.offerId;
  }

  @override
  int get hashCode => key.hashCode ^ offerId.hashCode;
}

/// generated route for
/// [_i21.HomeShellPage]
class HomeShellRoute extends _i52.PageRouteInfo<void> {
  const HomeShellRoute({List<_i52.PageRouteInfo>? children})
    : super(HomeShellRoute.name, initialChildren: children);

  static const String name = 'HomeShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i21.HomeShellPage();
    },
  );
}

/// generated route for
/// [_i22.LoginPage]
class LoginRoute extends _i52.PageRouteInfo<void> {
  const LoginRoute({List<_i52.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i22.LoginPage();
    },
  );
}

/// generated route for
/// [_i23.NotificationsPage]
class NotificationsRoute extends _i52.PageRouteInfo<void> {
  const NotificationsRoute({List<_i52.PageRouteInfo>? children})
    : super(NotificationsRoute.name, initialChildren: children);

  static const String name = 'NotificationsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i23.NotificationsPage();
    },
  );
}

/// generated route for
/// [_i24.ProfilePage]
class ProfileRoute extends _i52.PageRouteInfo<void> {
  const ProfileRoute({List<_i52.PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i24.ProfilePage();
    },
  );
}

/// generated route for
/// [_i25.SettingsPage]
class SettingsRoute extends _i52.PageRouteInfo<void> {
  const SettingsRoute({List<_i52.PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i25.SettingsPage();
    },
  );
}

/// generated route for
/// [_i26.SettingsShellPage]
class SettingsShellRoute extends _i52.PageRouteInfo<void> {
  const SettingsShellRoute({List<_i52.PageRouteInfo>? children})
    : super(SettingsShellRoute.name, initialChildren: children);

  static const String name = 'SettingsShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i26.SettingsShellPage();
    },
  );
}

/// generated route for
/// [_i27.SignUpPage]
class SignUpRoute extends _i52.PageRouteInfo<void> {
  const SignUpRoute({List<_i52.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i27.SignUpPage();
    },
  );
}

/// generated route for
/// [_i28.SlotPage]
class SlotRoute extends _i52.PageRouteInfo<void> {
  const SlotRoute({List<_i52.PageRouteInfo>? children})
    : super(SlotRoute.name, initialChildren: children);

  static const String name = 'SlotRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i28.SlotPage();
    },
  );
}

/// generated route for
/// [_i29.StrengthsPage]
class StrengthsRoute extends _i52.PageRouteInfo<StrengthsRouteArgs> {
  StrengthsRoute({
    _i53.Key? key,
    required String bookingId,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         StrengthsRoute.name,
         args: StrengthsRouteArgs(key: key, bookingId: bookingId),
         initialChildren: children,
       );

  static const String name = 'StrengthsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StrengthsRouteArgs>();
      return _i29.StrengthsPage(key: args.key, bookingId: args.bookingId);
    },
  );
}

class StrengthsRouteArgs {
  const StrengthsRouteArgs({this.key, required this.bookingId});

  final _i53.Key? key;

  final String bookingId;

  @override
  String toString() {
    return 'StrengthsRouteArgs{key: $key, bookingId: $bookingId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! StrengthsRouteArgs) return false;
    return key == other.key && bookingId == other.bookingId;
  }

  @override
  int get hashCode => key.hashCode ^ bookingId.hashCode;
}

/// generated route for
/// [_i30.StudentCoursesPage]
class StudentCoursesRoute extends _i52.PageRouteInfo<void> {
  const StudentCoursesRoute({List<_i52.PageRouteInfo>? children})
    : super(StudentCoursesRoute.name, initialChildren: children);

  static const String name = 'StudentCoursesRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i30.StudentCoursesPage();
    },
  );
}

/// generated route for
/// [_i31.StudentHomePage]
class StudentHomeRoute extends _i52.PageRouteInfo<void> {
  const StudentHomeRoute({List<_i52.PageRouteInfo>? children})
    : super(StudentHomeRoute.name, initialChildren: children);

  static const String name = 'StudentHomeRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i31.StudentHomePage();
    },
  );
}

/// generated route for
/// [_i32.StudentHomeworkPage]
class StudentHomeworkRoute extends _i52.PageRouteInfo<void> {
  const StudentHomeworkRoute({List<_i52.PageRouteInfo>? children})
    : super(StudentHomeworkRoute.name, initialChildren: children);

  static const String name = 'StudentHomeworkRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i32.StudentHomeworkPage();
    },
  );
}

/// generated route for
/// [_i33.StudentTodayPage]
class StudentTodayRoute extends _i52.PageRouteInfo<void> {
  const StudentTodayRoute({List<_i52.PageRouteInfo>? children})
    : super(StudentTodayRoute.name, initialChildren: children);

  static const String name = 'StudentTodayRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i33.StudentTodayPage();
    },
  );
}

/// generated route for
/// [_i34.TutorAvailabilityPage]
class TutorAvailabilityRoute extends _i52.PageRouteInfo<void> {
  const TutorAvailabilityRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorAvailabilityRoute.name, initialChildren: children);

  static const String name = 'TutorAvailabilityRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i34.TutorAvailabilityPage();
    },
  );
}

/// generated route for
/// [_i35.TutorClassesPage]
class TutorClassesRoute extends _i52.PageRouteInfo<void> {
  const TutorClassesRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorClassesRoute.name, initialChildren: children);

  static const String name = 'TutorClassesRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i35.TutorClassesPage();
    },
  );
}

/// generated route for
/// [_i36.TutorEarningsPage]
class TutorEarningsRoute extends _i52.PageRouteInfo<void> {
  const TutorEarningsRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorEarningsRoute.name, initialChildren: children);

  static const String name = 'TutorEarningsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i36.TutorEarningsPage();
    },
  );
}

/// generated route for
/// [_i37.TutorHomePage]
class TutorHomeRoute extends _i52.PageRouteInfo<void> {
  const TutorHomeRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorHomeRoute.name, initialChildren: children);

  static const String name = 'TutorHomeRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i37.TutorHomePage();
    },
  );
}

/// generated route for
/// [_i38.TutorKycPage]
class TutorKycRoute extends _i52.PageRouteInfo<void> {
  const TutorKycRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorKycRoute.name, initialChildren: children);

  static const String name = 'TutorKycRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i38.TutorKycPage();
    },
  );
}

/// generated route for
/// [_i39.TutorOffersPage]
class TutorOffersRoute extends _i52.PageRouteInfo<void> {
  const TutorOffersRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorOffersRoute.name, initialChildren: children);

  static const String name = 'TutorOffersRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i39.TutorOffersPage();
    },
  );
}

/// generated route for
/// [_i40.TutorPickPage]
class TutorPickRoute extends _i52.PageRouteInfo<void> {
  const TutorPickRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorPickRoute.name, initialChildren: children);

  static const String name = 'TutorPickRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i40.TutorPickPage();
    },
  );
}

/// generated route for
/// [_i41.TutorProfilePage]
class TutorProfileRoute extends _i52.PageRouteInfo<void> {
  const TutorProfileRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorProfileRoute.name, initialChildren: children);

  static const String name = 'TutorProfileRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i41.TutorProfilePage();
    },
  );
}

/// generated route for
/// [_i42.TutorSchedulePage]
class TutorScheduleRoute extends _i52.PageRouteInfo<void> {
  const TutorScheduleRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorScheduleRoute.name, initialChildren: children);

  static const String name = 'TutorScheduleRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i42.TutorSchedulePage();
    },
  );
}

/// generated route for
/// [_i43.TutorStudentsPage]
class TutorStudentsRoute extends _i52.PageRouteInfo<void> {
  const TutorStudentsRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorStudentsRoute.name, initialChildren: children);

  static const String name = 'TutorStudentsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i43.TutorStudentsPage();
    },
  );
}

/// generated route for
/// [_i44.TutorSubjectsPage]
class TutorSubjectsRoute extends _i52.PageRouteInfo<void> {
  const TutorSubjectsRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorSubjectsRoute.name, initialChildren: children);

  static const String name = 'TutorSubjectsRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i44.TutorSubjectsPage();
    },
  );
}

/// generated route for
/// [_i45.TutorWizardShellPage]
class TutorWizardShellRoute extends _i52.PageRouteInfo<void> {
  const TutorWizardShellRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorWizardShellRoute.name, initialChildren: children);

  static const String name = 'TutorWizardShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return _i52.WrappedRoute(child: const _i45.TutorWizardShellPage());
    },
  );
}

/// generated route for
/// [_i46.TutorWizardSubmittedPage]
class TutorWizardSubmittedRoute extends _i52.PageRouteInfo<void> {
  const TutorWizardSubmittedRoute({List<_i52.PageRouteInfo>? children})
    : super(TutorWizardSubmittedRoute.name, initialChildren: children);

  static const String name = 'TutorWizardSubmittedRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return _i52.WrappedRoute(child: const _i46.TutorWizardSubmittedPage());
    },
  );
}

/// generated route for
/// [_i47.WhiteboardBoardPage]
class WhiteboardBoardRoute extends _i52.PageRouteInfo<void> {
  const WhiteboardBoardRoute({List<_i52.PageRouteInfo>? children})
    : super(WhiteboardBoardRoute.name, initialChildren: children);

  static const String name = 'WhiteboardBoardRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i47.WhiteboardBoardPage();
    },
  );
}

/// generated route for
/// [_i48.WhiteboardChatPage]
class WhiteboardChatRoute extends _i52.PageRouteInfo<void> {
  const WhiteboardChatRoute({List<_i52.PageRouteInfo>? children})
    : super(WhiteboardChatRoute.name, initialChildren: children);

  static const String name = 'WhiteboardChatRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i48.WhiteboardChatPage();
    },
  );
}

/// generated route for
/// [_i49.WhiteboardRoomPage]
class WhiteboardRoomRoute extends _i52.PageRouteInfo<WhiteboardRoomRouteArgs> {
  WhiteboardRoomRoute({
    _i53.Key? key,
    required String sessionId,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         WhiteboardRoomRoute.name,
         args: WhiteboardRoomRouteArgs(key: key, sessionId: sessionId),
         rawPathParams: {'sessionId': sessionId},
         initialChildren: children,
       );

  static const String name = 'WhiteboardRoomRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<WhiteboardRoomRouteArgs>(
        orElse: () => WhiteboardRoomRouteArgs(
          sessionId: pathParams.getString('sessionId'),
        ),
      );
      return _i49.WhiteboardRoomPage(key: args.key, sessionId: args.sessionId);
    },
  );
}

class WhiteboardRoomRouteArgs {
  const WhiteboardRoomRouteArgs({this.key, required this.sessionId});

  final _i53.Key? key;

  final String sessionId;

  @override
  String toString() {
    return 'WhiteboardRoomRouteArgs{key: $key, sessionId: $sessionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WhiteboardRoomRouteArgs) return false;
    return key == other.key && sessionId == other.sessionId;
  }

  @override
  int get hashCode => key.hashCode ^ sessionId.hashCode;
}

/// generated route for
/// [_i50.WhiteboardShellPage]
class WhiteboardShellRoute
    extends _i52.PageRouteInfo<WhiteboardShellRouteArgs> {
  WhiteboardShellRoute({
    _i53.Key? key,
    required String sessionId,
    List<_i52.PageRouteInfo>? children,
  }) : super(
         WhiteboardShellRoute.name,
         args: WhiteboardShellRouteArgs(key: key, sessionId: sessionId),
         rawPathParams: {'sessionId': sessionId},
         initialChildren: children,
       );

  static const String name = 'WhiteboardShellRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<WhiteboardShellRouteArgs>(
        orElse: () => WhiteboardShellRouteArgs(
          sessionId: pathParams.getString('sessionId'),
        ),
      );
      return _i52.WrappedRoute(
        child: _i50.WhiteboardShellPage(
          key: args.key,
          sessionId: args.sessionId,
        ),
      );
    },
  );
}

class WhiteboardShellRouteArgs {
  const WhiteboardShellRouteArgs({this.key, required this.sessionId});

  final _i53.Key? key;

  final String sessionId;

  @override
  String toString() {
    return 'WhiteboardShellRouteArgs{key: $key, sessionId: $sessionId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WhiteboardShellRouteArgs) return false;
    return key == other.key && sessionId == other.sessionId;
  }

  @override
  int get hashCode => key.hashCode ^ sessionId.hashCode;
}

/// generated route for
/// [_i51.WhiteboardTakeHomePage]
class WhiteboardTakeHomeRoute extends _i52.PageRouteInfo<void> {
  const WhiteboardTakeHomeRoute({List<_i52.PageRouteInfo>? children})
    : super(WhiteboardTakeHomeRoute.name, initialChildren: children);

  static const String name = 'WhiteboardTakeHomeRoute';

  static _i52.PageInfo page = _i52.PageInfo(
    name,
    builder: (data) {
      return const _i51.WhiteboardTakeHomePage();
    },
  );
}
