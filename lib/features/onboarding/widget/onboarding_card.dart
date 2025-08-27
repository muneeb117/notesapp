

import 'package:google_fonts/google_fonts.dart';

import '../../../core/routes/imports.dart';

class OnboardingCard extends StatelessWidget {
  // final String title;
  final String subtitle;
  final String image;
  const OnboardingCard({
    super.key,
    // required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight * 0.6,
      width: double.infinity,
      child: Column(
        children: [
          Container(
            height: screenHeight * 0.7,
            width: double.infinity,
            color: AppColors.backgroundLight,
            child: Padding(
              padding: gapOnly(top: 75),
              child: Image.asset(image),
            ),
          ),
          Spacer(),
          // Text(
          //   // title,
          //   style: Theme.of(context).textTheme.titleLarge!.copyWith(
          //     fontWeight: FontWeight.w700,
          //     fontSize: t(22),
          //   ),
          // ),
          // gapVertical(10),
          Padding(
            padding: gapSymmetric(horizontal: 20),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
