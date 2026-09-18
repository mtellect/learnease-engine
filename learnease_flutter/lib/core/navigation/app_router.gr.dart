// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i23;
import 'package:flutter/material.dart' as _i24;
import 'package:learnease_client/learnease_client.dart' as _i25;
import 'package:learnease_flutter/features/authentication/pages/login_page.dart'
    as _i12;
import 'package:learnease_flutter/features/authentication/pages/sign_up_page.dart'
    as _i13;
import 'package:learnease_flutter/features/homepage/pages/home_page.dart'
    as _i11;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_academy_page.dart'
    as _i1;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_contact_page.dart'
    as _i2;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_seat_page.dart'
    as _i3;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_subjects_page.dart'
    as _i4;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_wizard_shell_page.dart'
    as _i5;
import 'package:learnease_flutter/features/onboarding/pages/agent/agent_wizard_submitted_page.dart'
    as _i6;
import 'package:learnease_flutter/features/onboarding/pages/demo/booked_page.dart'
    as _i7;
import 'package:learnease_flutter/features/onboarding/pages/demo/child_subject_page.dart'
    as _i8;
import 'package:learnease_flutter/features/onboarding/pages/demo/confirm_demo_page.dart'
    as _i9;
import 'package:learnease_flutter/features/onboarding/pages/demo/demo_wizard_shell_page.dart'
    as _i10;
import 'package:learnease_flutter/features/onboarding/pages/demo/slot_page.dart'
    as _i14;
import 'package:learnease_flutter/features/onboarding/pages/demo/strengths_page.dart'
    as _i15;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_availability_page.dart'
    as _i16;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_kyc_page.dart'
    as _i17;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_pick_page.dart'
    as _i18;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_profile_page.dart'
    as _i19;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_subjects_page.dart'
    as _i20;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_wizard_shell_page.dart'
    as _i21;
import 'package:learnease_flutter/features/onboarding/pages/tutor/tutor_wizard_submitted_page.dart'
    as _i22;

/// generated route for
/// [_i1.AgentAcademyPage]
class AgentAcademyRoute extends _i23.PageRouteInfo<void> {
  const AgentAcademyRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentAcademyRoute.name, initialChildren: children);

  static const String name = 'AgentAcademyRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i1.AgentAcademyPage();
    },
  );
}

/// generated route for
/// [_i2.AgentContactPage]
class AgentContactRoute extends _i23.PageRouteInfo<void> {
  const AgentContactRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentContactRoute.name, initialChildren: children);

  static const String name = 'AgentContactRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i2.AgentContactPage();
    },
  );
}

/// generated route for
/// [_i3.AgentSeatPage]
class AgentSeatRoute extends _i23.PageRouteInfo<void> {
  const AgentSeatRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentSeatRoute.name, initialChildren: children);

  static const String name = 'AgentSeatRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i3.AgentSeatPage();
    },
  );
}

/// generated route for
/// [_i4.AgentSubjectsPage]
class AgentSubjectsRoute extends _i23.PageRouteInfo<void> {
  const AgentSubjectsRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentSubjectsRoute.name, initialChildren: children);

  static const String name = 'AgentSubjectsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i4.AgentSubjectsPage();
    },
  );
}

/// generated route for
/// [_i5.AgentWizardShellPage]
class AgentWizardShellRoute extends _i23.PageRouteInfo<void> {
  const AgentWizardShellRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentWizardShellRoute.name, initialChildren: children);

  static const String name = 'AgentWizardShellRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return _i23.WrappedRoute(child: const _i5.AgentWizardShellPage());
    },
  );
}

/// generated route for
/// [_i6.AgentWizardSubmittedPage]
class AgentWizardSubmittedRoute extends _i23.PageRouteInfo<void> {
  const AgentWizardSubmittedRoute({List<_i23.PageRouteInfo>? children})
    : super(AgentWizardSubmittedRoute.name, initialChildren: children);

  static const String name = 'AgentWizardSubmittedRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i6.AgentWizardSubmittedPage();
    },
  );
}

/// generated route for
/// [_i7.BookedPage]
class BookedRoute extends _i23.PageRouteInfo<BookedRouteArgs> {
  BookedRoute({
    _i24.Key? key,
    required _i25.DemoBooking booking,
    List<_i23.PageRouteInfo>? children,
  }) : super(
         BookedRoute.name,
         args: BookedRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'BookedRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookedRouteArgs>();
      return _i7.BookedPage(key: args.key, booking: args.booking);
    },
  );
}

class BookedRouteArgs {
  const BookedRouteArgs({this.key, required this.booking});

  final _i24.Key? key;

  final _i25.DemoBooking booking;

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
/// [_i8.ChildSubjectPage]
class ChildSubjectRoute extends _i23.PageRouteInfo<void> {
  const ChildSubjectRoute({List<_i23.PageRouteInfo>? children})
    : super(ChildSubjectRoute.name, initialChildren: children);

  static const String name = 'ChildSubjectRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i8.ChildSubjectPage();
    },
  );
}

/// generated route for
/// [_i9.ConfirmDemoPage]
class ConfirmDemoRoute extends _i23.PageRouteInfo<void> {
  const ConfirmDemoRoute({List<_i23.PageRouteInfo>? children})
    : super(ConfirmDemoRoute.name, initialChildren: children);

  static const String name = 'ConfirmDemoRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i9.ConfirmDemoPage();
    },
  );
}

/// generated route for
/// [_i10.DemoWizardShellPage]
class DemoWizardShellRoute extends _i23.PageRouteInfo<void> {
  const DemoWizardShellRoute({List<_i23.PageRouteInfo>? children})
    : super(DemoWizardShellRoute.name, initialChildren: children);

  static const String name = 'DemoWizardShellRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return _i23.WrappedRoute(child: const _i10.DemoWizardShellPage());
    },
  );
}

/// generated route for
/// [_i11.HomePage]
class HomeRoute extends _i23.PageRouteInfo<void> {
  const HomeRoute({List<_i23.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i11.HomePage();
    },
  );
}

/// generated route for
/// [_i12.LoginPage]
class LoginRoute extends _i23.PageRouteInfo<void> {
  const LoginRoute({List<_i23.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i12.LoginPage();
    },
  );
}

/// generated route for
/// [_i13.SignUpPage]
class SignUpRoute extends _i23.PageRouteInfo<void> {
  const SignUpRoute({List<_i23.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i13.SignUpPage();
    },
  );
}

/// generated route for
/// [_i14.SlotPage]
class SlotRoute extends _i23.PageRouteInfo<void> {
  const SlotRoute({List<_i23.PageRouteInfo>? children})
    : super(SlotRoute.name, initialChildren: children);

  static const String name = 'SlotRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i14.SlotPage();
    },
  );
}

/// generated route for
/// [_i15.StrengthsPage]
class StrengthsRoute extends _i23.PageRouteInfo<StrengthsRouteArgs> {
  StrengthsRoute({
    _i24.Key? key,
    required String bookingId,
    List<_i23.PageRouteInfo>? children,
  }) : super(
         StrengthsRoute.name,
         args: StrengthsRouteArgs(key: key, bookingId: bookingId),
         initialChildren: children,
       );

  static const String name = 'StrengthsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StrengthsRouteArgs>();
      return _i15.StrengthsPage(key: args.key, bookingId: args.bookingId);
    },
  );
}

class StrengthsRouteArgs {
  const StrengthsRouteArgs({this.key, required this.bookingId});

  final _i24.Key? key;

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
/// [_i16.TutorAvailabilityPage]
class TutorAvailabilityRoute extends _i23.PageRouteInfo<void> {
  const TutorAvailabilityRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorAvailabilityRoute.name, initialChildren: children);

  static const String name = 'TutorAvailabilityRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i16.TutorAvailabilityPage();
    },
  );
}

/// generated route for
/// [_i17.TutorKycPage]
class TutorKycRoute extends _i23.PageRouteInfo<void> {
  const TutorKycRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorKycRoute.name, initialChildren: children);

  static const String name = 'TutorKycRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i17.TutorKycPage();
    },
  );
}

/// generated route for
/// [_i18.TutorPickPage]
class TutorPickRoute extends _i23.PageRouteInfo<void> {
  const TutorPickRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorPickRoute.name, initialChildren: children);

  static const String name = 'TutorPickRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i18.TutorPickPage();
    },
  );
}

/// generated route for
/// [_i19.TutorProfilePage]
class TutorProfileRoute extends _i23.PageRouteInfo<void> {
  const TutorProfileRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorProfileRoute.name, initialChildren: children);

  static const String name = 'TutorProfileRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i19.TutorProfilePage();
    },
  );
}

/// generated route for
/// [_i20.TutorSubjectsPage]
class TutorSubjectsRoute extends _i23.PageRouteInfo<void> {
  const TutorSubjectsRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorSubjectsRoute.name, initialChildren: children);

  static const String name = 'TutorSubjectsRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i20.TutorSubjectsPage();
    },
  );
}

/// generated route for
/// [_i21.TutorWizardShellPage]
class TutorWizardShellRoute extends _i23.PageRouteInfo<void> {
  const TutorWizardShellRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorWizardShellRoute.name, initialChildren: children);

  static const String name = 'TutorWizardShellRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return _i23.WrappedRoute(child: const _i21.TutorWizardShellPage());
    },
  );
}

/// generated route for
/// [_i22.TutorWizardSubmittedPage]
class TutorWizardSubmittedRoute extends _i23.PageRouteInfo<void> {
  const TutorWizardSubmittedRoute({List<_i23.PageRouteInfo>? children})
    : super(TutorWizardSubmittedRoute.name, initialChildren: children);

  static const String name = 'TutorWizardSubmittedRoute';

  static _i23.PageInfo page = _i23.PageInfo(
    name,
    builder: (data) {
      return const _i22.TutorWizardSubmittedPage();
    },
  );
}
