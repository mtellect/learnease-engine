// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i11;
import 'package:flutter/material.dart' as _i12;
import 'package:learnease_client/learnease_client.dart' as _i13;
import 'package:learnease_flutter/features/homepage/pages/home_page.dart'
    as _i5;
import 'package:learnease_flutter/features/onboarding/pages/booked_page.dart'
    as _i1;
import 'package:learnease_flutter/features/onboarding/pages/child_subject_page.dart'
    as _i2;
import 'package:learnease_flutter/features/onboarding/pages/confirm_demo_page.dart'
    as _i3;
import 'package:learnease_flutter/features/onboarding/pages/demo_wizard_shell_page.dart'
    as _i4;
import 'package:learnease_flutter/features/onboarding/pages/join_agent_page.dart'
    as _i6;
import 'package:learnease_flutter/features/onboarding/pages/join_tutor_page.dart'
    as _i7;
import 'package:learnease_flutter/features/onboarding/pages/slot_page.dart'
    as _i8;
import 'package:learnease_flutter/features/onboarding/pages/strengths_page.dart'
    as _i9;
import 'package:learnease_flutter/features/onboarding/pages/tutor_pick_page.dart'
    as _i10;

/// generated route for
/// [_i1.BookedPage]
class BookedRoute extends _i11.PageRouteInfo<BookedRouteArgs> {
  BookedRoute({
    _i12.Key? key,
    required _i13.DemoBooking booking,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         BookedRoute.name,
         args: BookedRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'BookedRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookedRouteArgs>();
      return _i1.BookedPage(key: args.key, booking: args.booking);
    },
  );
}

class BookedRouteArgs {
  const BookedRouteArgs({this.key, required this.booking});

  final _i12.Key? key;

  final _i13.DemoBooking booking;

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
/// [_i2.ChildSubjectPage]
class ChildSubjectRoute extends _i11.PageRouteInfo<void> {
  const ChildSubjectRoute({List<_i11.PageRouteInfo>? children})
    : super(ChildSubjectRoute.name, initialChildren: children);

  static const String name = 'ChildSubjectRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i2.ChildSubjectPage();
    },
  );
}

/// generated route for
/// [_i3.ConfirmDemoPage]
class ConfirmDemoRoute extends _i11.PageRouteInfo<void> {
  const ConfirmDemoRoute({List<_i11.PageRouteInfo>? children})
    : super(ConfirmDemoRoute.name, initialChildren: children);

  static const String name = 'ConfirmDemoRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i3.ConfirmDemoPage();
    },
  );
}

/// generated route for
/// [_i4.DemoWizardShellPage]
class DemoWizardShellRoute extends _i11.PageRouteInfo<void> {
  const DemoWizardShellRoute({List<_i11.PageRouteInfo>? children})
    : super(DemoWizardShellRoute.name, initialChildren: children);

  static const String name = 'DemoWizardShellRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return _i11.WrappedRoute(child: const _i4.DemoWizardShellPage());
    },
  );
}

/// generated route for
/// [_i5.HomePage]
class HomeRoute extends _i11.PageRouteInfo<void> {
  const HomeRoute({List<_i11.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i5.HomePage();
    },
  );
}

/// generated route for
/// [_i6.JoinAgentPage]
class JoinAgentRoute extends _i11.PageRouteInfo<void> {
  const JoinAgentRoute({List<_i11.PageRouteInfo>? children})
    : super(JoinAgentRoute.name, initialChildren: children);

  static const String name = 'JoinAgentRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i6.JoinAgentPage();
    },
  );
}

/// generated route for
/// [_i7.JoinTutorPage]
class JoinTutorRoute extends _i11.PageRouteInfo<void> {
  const JoinTutorRoute({List<_i11.PageRouteInfo>? children})
    : super(JoinTutorRoute.name, initialChildren: children);

  static const String name = 'JoinTutorRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i7.JoinTutorPage();
    },
  );
}

/// generated route for
/// [_i8.SlotPage]
class SlotRoute extends _i11.PageRouteInfo<void> {
  const SlotRoute({List<_i11.PageRouteInfo>? children})
    : super(SlotRoute.name, initialChildren: children);

  static const String name = 'SlotRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i8.SlotPage();
    },
  );
}

/// generated route for
/// [_i9.StrengthsPage]
class StrengthsRoute extends _i11.PageRouteInfo<StrengthsRouteArgs> {
  StrengthsRoute({
    _i12.Key? key,
    required String bookingId,
    List<_i11.PageRouteInfo>? children,
  }) : super(
         StrengthsRoute.name,
         args: StrengthsRouteArgs(key: key, bookingId: bookingId),
         initialChildren: children,
       );

  static const String name = 'StrengthsRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StrengthsRouteArgs>();
      return _i9.StrengthsPage(key: args.key, bookingId: args.bookingId);
    },
  );
}

class StrengthsRouteArgs {
  const StrengthsRouteArgs({this.key, required this.bookingId});

  final _i12.Key? key;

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
/// [_i10.TutorPickPage]
class TutorPickRoute extends _i11.PageRouteInfo<void> {
  const TutorPickRoute({List<_i11.PageRouteInfo>? children})
    : super(TutorPickRoute.name, initialChildren: children);

  static const String name = 'TutorPickRoute';

  static _i11.PageInfo page = _i11.PageInfo(
    name,
    builder: (data) {
      return const _i10.TutorPickPage();
    },
  );
}
