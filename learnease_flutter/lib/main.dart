import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'core/client.dart';
import 'core/navigation/app_router.dart';
import 'core/theme.dart';
import 'features/authentication/pages/greetings_page.dart';

final _appRouter = AppRouter();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Served under /app (base-href /app/). The public landing page lives
    // at / (server-rendered). Routes are declared in core/navigation.
    return MaterialApp.router(
      title: 'Learnease',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      routerConfig: _appRouter.config(),
    );
  }
}

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learnease')),
      body: const GreetingsPage(),
    );
  }
}
