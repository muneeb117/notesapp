import 'imports.dart';

class AppRoutes {
  static Route<dynamic>? Function(RouteSettings)? onGenerateRoute = (settings) {
    switch (settings.name) {
      case '/':
        return NavigationAnimation(settings: settings, page: SplashScreen());
        case '/dashboardScreen':
        return NavigationAnimation(settings: settings, page: OnboardingScreen());
         case '/loginScreen':
        return NavigationAnimation(settings: settings, page: LoginScreen());
        case '/signUpScreen':
        return NavigationAnimation(settings: settings, page: SignupScreen());
        case '/forgetPasswordScreen':
        return NavigationAnimation(settings: settings, page: ForgetPasswordScreen());
        case '/successScreen':
        return NavigationAnimation(settings: settings, page: SuccessScreen(),
        );
        case '/homeScreen':
        return NavigationAnimation(settings: settings, page: HomeScreen());
        case '/profileDetails':
        return NavigationAnimation(settings: settings, page: ProfileDetails());
        case '/accessLogScreen':
        return NavigationAnimation(settings: settings, page: AccessLogScreen());
        case '/chatScreen':
        return NavigationAnimation(settings: settings, page: ChatScreen());
        case '/recordAudio':
        return NavigationAnimation(settings: settings, page: RecordAudio());
        case '/profileScreen':
        return NavigationAnimation(settings: settings, page: ProfileScreen());
        case '/documentLog':
        return NavigationAnimation(settings: settings, page: DocumentLog());
    }
    return null;
  };
}
