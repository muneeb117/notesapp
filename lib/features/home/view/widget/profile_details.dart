import '../../../../core/routes/imports.dart';
import '../../data/model/profile_model.dart';
import 'action_card.dart';
import 'upload_dialog.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = ProfileModel.getSelectedProfile();
    if (profile == null) {
      return Scaffold(
        body: Center(
          child: Text('No profile selected'),
        ),
      );
    }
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
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: SvgPicture.asset(
                      'assets/icons/back.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  gapHorizontal(16),
                  Text(
                    'Details',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: h(18),
                    ),
                  ),
                ],
              ),
              gapVertical(40),
              Row(
                children: [
                  Container(
                    width: w(80),
                    height: h(80),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(profile.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  gapHorizontal(20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: h(18),
                        ),
                      ),
                      gapVertical(4),
                      Text(
                        '${profile.role} • ${profile.date}',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: h(14),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              gapVertical(40),
              Expanded(
                child: Column(
                  children: [
                    ActionCard(
                      backgroundColor: AppColors.card1,
                      iconPath: SvgIcons.assetsIconsMic,
                      title: 'Record Audio',
                      onTap: () {
                        Navigator.pushNamed(context, '/recordAudio');
                      },
                    ),
                    ActionCard(
                      backgroundColor: AppColors.card2,
                      iconPath: SvgIcons.assetsIconsDocument,
                      title: 'Upload Document or Audio',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => UploadDialog(),
                        );
                      },
                    ),
                    ActionCard(
                      backgroundColor: AppColors.card3,
                      iconPath: SvgIcons.assetsIconsAccess,
                      title: 'Access Log Records',
                      onTap: () {
                        Navigator.pushNamed(context, '/accessLogScreen');
                      },
                    ),
                    ActionCard(
                      backgroundColor: AppColors.card4,
                      iconPath: SvgIcons.assetsIconsChat,
                      title: 'Ask AI',
                      onTap: () {
                        Navigator.pushNamed(context, '/chatScreen');
                      },
                    ),
                    ActionCard(
                      backgroundColor: AppColors.card5,
                      iconPath: SvgIcons.assetsIconsProfile,
                      title: 'Edit Profile',
                      onTap: () {
                        Navigator.pushNamed(context, '/profileScreen');
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}