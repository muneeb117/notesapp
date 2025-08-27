import '../../../../core/routes/imports.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOffLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        centerTitle: true,
        title: Text(
          'Forgot Password',
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontSize: t(16),
            fontWeight: FontWeight.w700,
          ),
        ),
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
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: gapSymmetric(horizontal: 20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gapVertical(20),
                Text(
                  "Enter your registered email address below. We'll send you a one-time passcode (OTP) to reset your password.",
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: t(14),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                gapVertical(12),
                ForgetPasswordTextField(
                  controller: emailController,
                  validator: Validators.email,
                ),
                gapVertical(18),
                CustomButton(
                  width: double.infinity,
                  height: h(50),
                  backgroundColor: Theme.of(context).primaryColor,
                  elevation: 0,
                  borderRadius: t(10),
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    if (formKey.currentState?.validate() ?? false) {
                      Push.to(route: '/successScreen');
                    }
                  },
                  child: Text(
                    'Reset Password',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.sufaceLight,
                    ),
                  ),
                ),
                gapVertical(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
