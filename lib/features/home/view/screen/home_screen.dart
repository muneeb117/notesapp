import '../../../../core/routes/imports.dart';
import '../provider/home_provider.dart';
import '../widget/profile_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: Consumer<HomeProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: gapSymmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    gapVertical(20),
                    Row(
                      children: [
                        Container(
                          width: w(70),
                          height: h(70),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage('assets/images/user.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        gapHorizontal(16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good Morning,',
                              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'John',
                              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    gapVertical(20),
                    Text(
                      'Who you want to record today?',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic
                      ),
                    ),
                    gapVertical(16),
                    Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: provider.profiles.length,
                        itemBuilder: (context, index) {
                          final profile = provider.profiles[index];
                          return ProfileCard(
                            name: profile['name'],
                            role: profile['role'],
                            date: profile['date'],
                            image: profile['image'],
                            isSelected: provider.selectedProfileIndex == index,
                            onTap: () => provider.selectProfile(index),
                          );
                        },
                      ),
                    ),
                    gapVertical(20),
                    CustomButton(
                      width: double.infinity,
                      height: h(50),
                      backgroundColor: AppColors.cardBorderColor,
                      
                      elevation: 0,
                      borderRadius: t(12),
                      onPressed: () => provider.addProfile(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            size: t(20),
                            color: Theme.of(context).colorScheme.scrim,
                          ),
                          gapHorizontal(8),
                          Text(
                            'Add Profile',
                            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).colorScheme.scrim,
                            ),
                          ),
                        ],
                      ),
                    ),
                    gapVertical(30),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}