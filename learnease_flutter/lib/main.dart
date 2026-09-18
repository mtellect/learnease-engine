import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'core/navigation/app_router.dart';
import 'core/startup/startup_service.dart';
import 'core/resources/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Path URLs (no hash): /demo resolves directly in debug, and /app/demo
  // in the production serving (base-href /app/).
  usePathUrlStrategy();
  await StartUpService.instance.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Served under /app (base-href /app/). The public landing page lives
    // at / (server-rendered). Routes are declared in core/navigation.
    // Flow-scoped providers (e.g. the demo wizard) are provided by their
    // shell pages, not here, so each journey starts from fresh state.
    // (Reintroduce MultiProvider here when the first app-wide provider lands.)

    // get_it singletons are exposed to the tree here (dey_chop convention).
    // return MultiProvider(
    //   providers: [
    //     /// Add otherproviders here
    //   ],
    //   child: MaterialApp.router(
    //     title: 'Learnease',
    //     theme: buildTheme(Brightness.light),
    //     darkTheme: buildTheme(Brightness.dark),
    //     themeMode: ThemeMode.system,
    //     routerConfig: _appRouter.config(),
    //   ),
    // );

    return MaterialApp.router(
      title: 'Learnease',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      routerConfig: getIt<AppRouter>().config(),
    );
  }
}
