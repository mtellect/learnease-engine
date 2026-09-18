import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/features/onboarding/providers/demo_wizard_provider.dart';
import 'package:provider/provider.dart';

import 'core/navigation/app_router.dart';
import 'core/startup/startup_service.dart';
import 'core/theme.dart';
import 'features/authentication/pages/greetings_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StartUpService.instance.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Served under /app (base-href /app/). The public landing page lives
    // at / (server-rendered). Routes are declared in core/navigation.
    // get_it singletons are exposed to the tree here (dey_chop convention).
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(
          value: getIt<DemoWizardProvider>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Learnease',
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        routerConfig: AppRouter().config(),
      ),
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
