import 'package:profile_assistant/core/routes/app_routes.dart';
import 'package:profile_assistant/core/routes/imports.dart';
import 'package:profile_assistant/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => OnboardingProvider()),
        ],
        child: MaterialApp(
          builder: (context, child) {
            return MediaQuery.withNoTextScaling(child: child!);
          },
          title: 'ProfileAssistant',
          initialRoute: '/',
          navigatorKey: Push.navigatorKey,
          onGenerateRoute: AppRoutes.onGenerateRoute,
          themeMode: ThemeMode.system,
          theme: AppTheme.lightTheme(context),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
