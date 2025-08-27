import '../../../core/routes/imports.dart';

class OnboardingProvider extends ChangeNotifier {
  List<Map<String, dynamic>> onboardingData = [
    {
      'title': '',
      'subtitle':
          'Lorem ipsem is a dummy text. Lorem ipsem is a dummy text. Lorem ipsem is a dummy text.',
      'image': 'assets/images/1.png',
    },
    {
      'title': '',
      'subtitle':
          'Lorem ipsem is a dummy text. Lorem ipsem is a dummy text. Lorem ipsem is a dummy text. ',
      'image': 'assets/images/2.png',
    },
    {
      'title': '',
      'subtitle':
          'Lorem ipsem is a dummy text. Lorem ipsem is a dummy text. Lorem ipsem is a dummy text. ',
      'image': 'assets/images/3.png',
    },
  ];

  final controller = PageController();
  int _page = 0;
  int get page => _page;
  set setPage(int page) {
    _page = page;
    notifyListeners();
  }

  nextPage() {
    if (page == 2) {
      clearOnboarding();
      Push.replace(route: '/loginScreen');
      return;
    }

    controller.nextPage(
      duration: Duration(milliseconds: 375),
      curve: Curves.easeIn,
    );
  }

  OnboardingProvider() {
    controller.addListener(() {
      if (controller.hasClients && controller.page != null) {
        setPage = controller.page!.round();
      }
    });
  }

  clearOnboarding() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('onboarding', true);
    } catch (e) {
      // Silently handle error
    }
  }
}
