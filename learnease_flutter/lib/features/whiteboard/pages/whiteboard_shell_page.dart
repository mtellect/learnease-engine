import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/startup/startup_service.dart';
import '../providers/room_provider.dart';
import '../services/room_service.dart';
import '../widgets/whiteboard_bottom_bar.dart';
import '../widgets/whiteboard_top_bar.dart';

/// Shell for live class session — room, chat, take-home handoff.
///
/// Owns the [RoomProvider] for this session: joins on entry, leaves on
/// dispose, and exposes it to the room page + bottom-bar controls.
@RoutePage()
class WhiteboardShellPage extends StatefulWidget {
  final String sessionId;

  const WhiteboardShellPage({
    super.key,
    @pathParam required this.sessionId,
  });

  @override
  State<WhiteboardShellPage> createState() => _WhiteboardShellPageState();
}

class _WhiteboardShellPageState extends State<WhiteboardShellPage> {
  late final RoomProvider _room;

  @override
  void initState() {
    super.initState();
    // Per-session provider (not a get_it singleton): one instance per room.
    _room = RoomProvider(getIt<IRoomService>());
    _room.join(widget.sessionId);
  }

  @override
  void dispose() {
    // Leave the room + drop stream subscriptions on exit.
    _room.leave();
    _room.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<RoomProvider>.value(
      value: _room,
      child: AutoTabsRouter(
        routes: [
          WhiteboardRoomRoute(sessionId: widget.sessionId),
          const WhiteboardChatRoute(),
          const WhiteboardTakeHomeRoute(),
        ],
        builder: (context, child) {
          final tabsRouter = AutoTabsRouter.of(context);

          return Scaffold(
            backgroundColor: AppColors.surfaceSoft,
            body: Column(
              children: [
                WhiteboardTopBar(sessionId: widget.sessionId),
                Expanded(child: child),
                WhiteboardBottomBar(tabsRouter: tabsRouter),
              ],
            ),
          );
        },
      ),
    );
  }
}

