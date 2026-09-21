import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/startup/startup_service.dart';
import '../../assessment/providers/session_take_home_provider.dart';
import '../../assessment/services/i_assessment_service.dart';
import '../providers/chat_provider.dart';
import '../providers/room_provider.dart';
import '../providers/whiteboard_provider.dart';
import '../services/room_service.dart';
import '../widgets/whiteboard_bottom_bar.dart';
import '../widgets/whiteboard_class_header.dart';

/// Shell for live class session — room, board, chat, take-home handoff.
///
/// Providers are registered at the route wrapper (see [wrappedRoute]) and are
/// scoped to this session: [RoomProvider] joins on creation and leaves on
/// dispose; [WhiteboardProvider] owns the board + leading-mode state.
@RoutePage()
class WhiteboardShellPage extends StatelessWidget implements AutoRouteWrapper {
  final String sessionId;

  const WhiteboardShellPage({
    super.key,
    @pathParam required this.sessionId,
  });

  /// POC placeholder: the classroom demo runs as the tutor. Auth will supply
  /// the real role/identity later.
  static const _isTutor = true;

  @override
  Widget wrappedRoute(BuildContext context) {
    final service = getIt<IRoomService>();
    final assessment = getIt<IAssessmentService>();
    // Same POC identity the room joins with (see RoomProvider.join defaults);
    // auth supplies the real profile later.
    final authorRole = _isTutor ? UserRole.tutor : UserRole.student;
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<RoomProvider>(
          lazy: false,
          create: (_) => RoomProvider(service)
            ..join(
              sessionId,
              role: authorRole,
            ),
        ),
        ChangeNotifierProvider<WhiteboardProvider>(
          lazy: false,
          create: (_) => WhiteboardProvider(
            adapter: service.roomAdapter,
            isTutor: _isTutor,
          ),
        ),
        ChangeNotifierProvider<ChatProvider>(
          lazy: false,
          create: (_) => ChatProvider(
            service,
            sessionId: sessionId,
            authorIdentity: 'student-adaeze',
            authorName: 'Adaeze',
            authorRole: authorRole,
          )..load(),
        ),
        ChangeNotifierProvider<SessionTakeHomeProvider>(
          lazy: false,
          create: (_) =>
              SessionTakeHomeProvider(assessment, sessionId: sessionId)..load(),
        ),
      ],
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: [
        WhiteboardRoomRoute(sessionId: sessionId),
        const WhiteboardBoardRoute(),
        const WhiteboardChatRoute(),
        const WhiteboardTakeHomeRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              WhiteboardClassHeader(
                sessionId: sessionId,
                tabsRouter: tabsRouter,
              ),
              Expanded(
                child: _LeadingModeFollower(
                  tabsRouter: tabsRouter,
                  child: child,
                ),
              ),
              WhiteboardBottomBar(),
            ],
          ),
        );
      },
    );
  }
}

/// Transparent wrapper that keeps students on the tutor's presented surface
/// (leading mode).
///
/// Subscribes to [WhiteboardProvider] in [didChangeDependencies] and switches
/// the tab from the listener — never during build.
class _LeadingModeFollower extends StatefulWidget {
  final TabsRouter tabsRouter;
  final Widget child;

  const _LeadingModeFollower({
    required this.tabsRouter,
    required this.child,
  });

  @override
  State<_LeadingModeFollower> createState() => _LeadingModeFollowerState();
}

class _LeadingModeFollowerState extends State<_LeadingModeFollower> {
  WhiteboardProvider? _board;

  static int _indexForSurface(WhiteboardSurface surface) => switch (surface) {
    WhiteboardSurface.room => 0,
    WhiteboardSurface.board => 1,
    WhiteboardSurface.chat => 2,
    WhiteboardSurface.takeHome => 3,
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final board = context.read<WhiteboardProvider>();
    if (!identical(board, _board)) {
      _board?.removeListener(_onBoardChanged);
      _board = board..addListener(_onBoardChanged);
    }
  }

  void _onBoardChanged() {
    final board = _board;
    if (board == null) return;
    // Only students follow, and only while leading mode is on.
    if (board.isTutor || !board.value.leading) return;
    final target = _indexForSurface(board.value.presentSurface);
    if (widget.tabsRouter.activeIndex != target) {
      widget.tabsRouter.setActiveIndex(target);
    }
  }

  @override
  void dispose() {
    _board?.removeListener(_onBoardChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
