import 'package:profile_assistant/core/images/images.dart';
import '../../../../core/routes/imports.dart';
import '../provider/profile_provider.dart';
import '../widget/profile_text_field.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileProvider(),
      child: Consumer<ProfileProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: gapSymmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                              'Edit Profiles',
                              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: t(18),
                              ),
                            ),
                          ],
                        ),
                        SvgPicture.asset(
                          SvgIcons.assetsIconsBin,
                          width: w(24),
                          height: h(24),
                          colorFilter: ColorFilter.mode(
                            AppColors.red,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      padding: gapSymmetric(horizontal: 20),
                      child: Column(
                        children: [
                          gapVertical(20),
                          Container(
                            width: w(150),
                            height: h(150),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(Assets.assetsImagesUser),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          gapVertical(30),
                          ProfileTextField(
                            controller: provider.fullNameController,
                            label: 'Full Name',
                            hintText: 'Your full name',
                          ),
                          gapVertical(10),
                          ProfileTextField(
                            controller: provider.dateOfBirthController,
                            label: 'Date of birth',
                            hintText: 'DOB',
                          ),
                          gapVertical(10),
                          ProfileTextField(
                            controller: provider.relationshipRoleController,
                            label: 'RelationshipRole',
                            hintText: 'Kid',
                          ),
                          gapVertical(20),
                          CustomButton(
                            width: double.infinity,
                            height: h(50),
                            backgroundColor: AppColors.submitbutton,
                            borderRadius: t(12),
                            onPressed: () {
                              provider.saveProfile();
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Save',
                              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          gapVertical(60),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}