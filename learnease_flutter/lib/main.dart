import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:learnease_flutter/features/onboarding/providers/demo_wizard_provider.dart';
import 'package:provider/provider.dart';

import 'core/navigation/app_router.dart';
import 'core/startup/startup_service.dart';
import 'core/resources/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Path URLs (no hash): /demo resolves directly in debug, and /app/demo
  // in the production serving (base-href /app/).
  usePathUrlStrategy();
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
