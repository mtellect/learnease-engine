part of 'app_router.dart';

class TransitionRoute extends CustomRoute {
  TransitionRoute({required super.page});

  TransitionRoute.fadeIn({
    required super.page,
    super.fullscreenDialog,
    super.children,
    super.guards,
    super.initial,
    super.path,
    super.maintainState,
    super.opaque,
  }) : super(
         transitionsBuilder: TransitionsBuilders.fadeIn,
         duration: const Duration(milliseconds: 200),
       );
}
