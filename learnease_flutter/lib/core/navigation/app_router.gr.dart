// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i10;
import 'package:flutter/material.dart' as _i11;
import 'package:learnease_client/learnease_client.dart' as _i12;
import 'package:learnease_flutter/features/onboarding/models/demo_draft.dart'
    as _i13;
import 'package:learnease_flutter/features/onboarding/pages/booked_page.dart'
    as _i1;
import 'package:learnease_flutter/features/onboarding/pages/child_subject_page.dart'
    as _i2;
import 'package:learnease_flutter/features/onboarding/pages/confirm_demo_page.dart'
    as _i3;
import 'package:learnease_flutter/features/onboarding/pages/join_agent_page.dart'
    as _i5;
import 'package:learnease_flutter/features/onboarding/pages/join_tutor_page.dart'
    as _i6;
import 'package:learnease_flutter/features/onboarding/pages/slot_page.dart'
    as _i7;
import 'package:learnease_flutter/features/onboarding/pages/strengths_page.dart'
    as _i8;
import 'package:learnease_flutter/features/onboarding/pages/tutor_pick_page.dart'
    as _i9;
import 'package:learnease_flutter/main.dart' as _i4;

/// generated route for
/// [_i1.BookedPage]
class BookedRoute extends _i10.PageRouteInfo<BookedRouteArgs> {
  BookedRoute({
    _i11.Key? key,
    required _i12.DemoBooking booking,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         BookedRoute.name,
         args: BookedRouteArgs(key: key, booking: booking),
         initialChildren: children,
       );

  static const String name = 'BookedRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BookedRouteArgs>();
      return _i1.BookedPage(key: args.key, booking: args.booking);
    },
  );
}

class BookedRouteArgs {
  const BookedRouteArgs({this.key, required this.booking});

  final _i11.Key? key;

  final _i12.DemoBooking booking;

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
class ChildSubjectRoute extends _i10.PageRouteInfo<void> {
  const ChildSubjectRoute({List<_i10.PageRouteInfo>? children})
    : super(ChildSubjectRoute.name, initialChildren: children);

  static const String name = 'ChildSubjectRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i2.ChildSubjectPage();
    },
  );
}

/// generated route for
/// [_i3.ConfirmDemoPage]
class ConfirmDemoRoute extends _i10.PageRouteInfo<ConfirmDemoRouteArgs> {
  ConfirmDemoRoute({
    _i11.Key? key,
    required _i13.DemoDraft draft,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         ConfirmDemoRoute.name,
         args: ConfirmDemoRouteArgs(key: key, draft: draft),
         initialChildren: children,
       );

  static const String name = 'ConfirmDemoRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ConfirmDemoRouteArgs>();
      return _i3.ConfirmDemoPage(key: args.key, draft: args.draft);
    },
  );
}

class ConfirmDemoRouteArgs {
  const ConfirmDemoRouteArgs({this.key, required this.draft});

  final _i11.Key? key;

  final _i13.DemoDraft draft;

  @override
  String toString() {
    return 'ConfirmDemoRouteArgs{key: $key, draft: $draft}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ConfirmDemoRouteArgs) return false;
    return key == other.key && draft == other.draft;
  }

  @override
  int get hashCode => key.hashCode ^ draft.hashCode;
}

/// generated route for
/// [_i4.HomePage]
class HomeRoute extends _i10.PageRouteInfo<void> {
  const HomeRoute({List<_i10.PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i4.HomePage();
    },
  );
}

/// generated route for
/// [_i5.JoinAgentPage]
class JoinAgentRoute extends _i10.PageRouteInfo<void> {
  const JoinAgentRoute({List<_i10.PageRouteInfo>? children})
    : super(JoinAgentRoute.name, initialChildren: children);

  static const String name = 'JoinAgentRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i5.JoinAgentPage();
    },
  );
}

/// generated route for
/// [_i6.JoinTutorPage]
class JoinTutorRoute extends _i10.PageRouteInfo<void> {
  const JoinTutorRoute({List<_i10.PageRouteInfo>? children})
    : super(JoinTutorRoute.name, initialChildren: children);

  static const String name = 'JoinTutorRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      return const _i6.JoinTutorPage();
    },
  );
}

/// generated route for
/// [_i7.SlotPage]
class SlotRoute extends _i10.PageRouteInfo<SlotRouteArgs> {
  SlotRoute({
    _i11.Key? key,
    required _i13.DemoDraft draft,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         SlotRoute.name,
         args: SlotRouteArgs(key: key, draft: draft),
         initialChildren: children,
       );

  static const String name = 'SlotRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SlotRouteArgs>();
      return _i7.SlotPage(key: args.key, draft: args.draft);
    },
  );
}

class SlotRouteArgs {
  const SlotRouteArgs({this.key, required this.draft});

  final _i11.Key? key;

  final _i13.DemoDraft draft;

  @override
  String toString() {
    return 'SlotRouteArgs{key: $key, draft: $draft}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SlotRouteArgs) return false;
    return key == other.key && draft == other.draft;
  }

  @override
  int get hashCode => key.hashCode ^ draft.hashCode;
}

/// generated route for
/// [_i8.StrengthsPage]
class StrengthsRoute extends _i10.PageRouteInfo<StrengthsRouteArgs> {
  StrengthsRoute({
    _i11.Key? key,
    required String bookingId,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         StrengthsRoute.name,
         args: StrengthsRouteArgs(key: key, bookingId: bookingId),
         initialChildren: children,
       );

  static const String name = 'StrengthsRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<StrengthsRouteArgs>();
      return _i8.StrengthsPage(key: args.key, bookingId: args.bookingId);
    },
  );
}

class StrengthsRouteArgs {
  const StrengthsRouteArgs({this.key, required this.bookingId});

  final _i11.Key? key;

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
/// [_i9.TutorPickPage]
class TutorPickRoute extends _i10.PageRouteInfo<TutorPickRouteArgs> {
  TutorPickRoute({
    _i11.Key? key,
    required _i13.DemoDraft draft,
    List<_i10.PageRouteInfo>? children,
  }) : super(
         TutorPickRoute.name,
         args: TutorPickRouteArgs(key: key, draft: draft),
         initialChildren: children,
       );

  static const String name = 'TutorPickRoute';

  static _i10.PageInfo page = _i10.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<TutorPickRouteArgs>();
      return _i9.TutorPickPage(key: args.key, draft: args.draft);
    },
  );
}

class TutorPickRouteArgs {
  const TutorPickRouteArgs({this.key, required this.draft});

  final _i11.Key? key;

  final _i13.DemoDraft draft;

  @override
  String toString() {
    return 'TutorPickRouteArgs{key: $key, draft: $draft}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TutorPickRouteArgs) return false;
    return key == other.key && draft == other.draft;
  }

  @override
  int get hashCode => key.hashCode ^ draft.hashCode;
}
