import '../../../core/routes/imports.dart';

class DocumentLog extends StatelessWidget {
  const DocumentLog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          padding: gapSymmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              gapVertical(20),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(
                      SvgIcons.assetsIconsBack,
                      width: w(24),
                      height: h(24),
                    ),
                  ),
                  gapHorizontal(16),
                  Text(
                    'Log Name',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: t(18),
                    ),
                  ),
                ],
              ),
              gapVertical(20),
              Text(
                'Define Your App\'s Purpose and Target Audience',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: t(18),
                  color: AppColors.black,
                ),
              ),
              gapVertical(10),
              Text(
                'Before starting development, it\'s crucial to define the app\'s purpose and identify the target audience. Ask yourself:\n• What problem does my app solve?',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: t(18),
                  height: 1.5,
                ),
              ),
              gapVertical(10),
              Text(
                'Conduct Market Research',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: t(18),
                  color: AppColors.black,
                  fontStyle: FontStyle.italic
                ),
                textAlign: TextAlign.left,
              ),
              gapVertical(10),
              Text(
                'Understanding the market landscape helps in refining your idea. Key actions include:\n✓ Identifying competitors and analyzing their strengths/weaknesses\n✓ Gathering user feedback on existing solutions',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: t(18),
                  height: 1.5,
                ),
              ),
              gapVertical(10),
              Text(
                'Conduct Market Research',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: t(18),
                  color: AppColors.black,
                  fontStyle: FontStyle.italic
                ),
                textAlign: TextAlign.left,
              ),
              gapVertical(10),
              Text(
                'Understanding the market landscape helps in refining your idea. Key actions include:\n✓ Identifying competitors and analyzing their strengths/weaknesses\n✓ Gathering user feedback on existing solutions',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: t(18),
                  height: 1.5,
                ),
              ),
              gapVertical(50),
            ],
          ),
        ),
      ),
    );
  }
}