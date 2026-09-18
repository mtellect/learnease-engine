import 'package:auto_route/auto_route.dart';
import 'package:learnease_flutter/core/navigation/app_router.gr.dart';

part 'app_route_paths.dart';
part 'custom_routes.dart';

/// App router (auto_route, dey_chop convention).
///
/// Pages are annotated with `@RoutePage()` and grouped here with fade
/// transitions. Guards (auth) land in Sprint 1 alongside serverpod_auth.
/// Demo steps use flat full paths (`/demo/tutor`, …) — no shell needed
/// for the linear booking wizard.
@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    TransitionRoute.fadeIn(
      page: HomeRoute.page,
      path: AppRoutePath.home.path,
      initial: true,
    ),
    TransitionRoute.fadeIn(
      page: ChildSubjectRoute.page,
      path: AppRoutePath.demo.path,
    ),
    TransitionRoute.fadeIn(
      page: TutorPickRoute.page,
      path: AppRoutePath.demoTutor.path,
    ),
    TransitionRoute.fadeIn(
      page: SlotRoute.page,
      path: AppRoutePath.demoSlot.path,
    ),
    TransitionRoute.fadeIn(
      page: ConfirmDemoRoute.page,
      path: AppRoutePath.demoConfirm.path,
    ),
    TransitionRoute.fadeIn(
      page: BookedRoute.page,
      path: AppRoutePath.demoBooked.path,
    ),
    TransitionRoute.fadeIn(
      page: StrengthsRoute.page,
      path: AppRoutePath.demoResult.path,
    ),
    TransitionRoute.fadeIn(
      page: JoinTutorRoute.page,
      path: AppRoutePath.joinTutor.path,
    ),
    TransitionRoute.fadeIn(
      page: JoinAgentRoute.page,
      path: AppRoutePath.joinAgent.path,
    ),
  ];
}
