

import '../../../core/routes/imports.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      builder: (context, child) {
        return Consumer<OnboardingProvider>(
          builder: (context, provider, child) {
            return Scaffold(
              body: Column(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.8,
                    width: double.infinity,
                    child: PageView(
                      controller: provider.controller,
                      onPageChanged: (index) => provider.setPage = index,
                      children: List.generate(provider.onboardingData.length, (
                        index,
                      ) {
                        return OnboardingCard(
                          // title: provider.onboardingData[index]['title'],
                          subtitle: provider.onboardingData[index]['subtitle'],
                          image: provider.onboardingData[index]['image'],
                        );
                      }),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      provider.onboardingData.length,
                      (index) => buildDot(context, index, provider.page),
                    ),
                  ),
                  Padding(
                    padding: gapSymmetric(vertical: 50, horizontal: 12),
                    child: Row(
                      children: [
                        CustomButton(
                          width: w(100),
                          borderRadius: t(8),
                          backgroundColor: Colors.white,
                          elevation: 0,
                          height: h(50),
                          onPressed: () {
                            provider.clearOnboarding();
                            Push.replace(route: '/loginScreen');
                          },
                          child: Text(
                            'Skip',
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(fontWeight: FontWeight.w400),
                          ),
                        ),
                        gapHorizontal(10),
                        Flexible(
                          child: CustomButton(
                            width: double.infinity,
                            borderRadius: t(8),
                            backgroundColor: Theme.of(context).primaryColor,
                            height: h(50),
                            onPressed: () => provider.nextPage(),
                            child: Text(
                              'Next',
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(
                                    color: AppColors.sufaceLight,
                                    fontWeight: FontWeight.w600,

                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
