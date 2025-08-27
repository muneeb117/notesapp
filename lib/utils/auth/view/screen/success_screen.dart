

import '../../../../core/routes/imports.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOffLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        centerTitle: true,
        title: Text('Success', style: Theme.of(context).textTheme.titleMedium),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: SvgPicture.asset(
            SvgIcons.assetsIconsBack,
            width: w(25),
            colorFilter: ColorFilter.mode(
              Theme.of(context).colorScheme.scrim,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: gapSymmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(SvgIcons.assetsIconsAllset, width: w(100)),
                  gapVertical(40),
                  Text(
                    "You're All Set!",
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontSize: t(24),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  gapVertical(16),
                  Text(
                    'Your password has been successfully updated.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: t(14),
                    ),
                  ),
                ],
              ),
            ),
            CustomButton(
              width: double.infinity,
              height: h(50),
              backgroundColor: Theme.of(context).primaryColor,
              elevation: 0,
              borderRadius: t(10),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Go to Login',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.sufaceLight,
                ),
              ),
            ),
            gapVertical(30),
          ],
        ),
      ),
    );
  }
}
