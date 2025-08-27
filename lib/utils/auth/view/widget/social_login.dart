import 'package:flutter/gestures.dart';
import '../../../../core/routes/imports.dart';

class SocialLogin extends StatelessWidget {
  final bool isLoading;
  const SocialLogin({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        gapVertical(10),
        Row(
          children: [
            Expanded(
              child: Divider(
                endIndent: w(12),
                height: 1,
                color: Theme.of(context).hintColor.withOpacity(0.5),
                thickness: w(0.5),
              ),
            ),
            Text(
              'or',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
            ),
            Expanded(
              child: Divider(
                indent: w(12),
                height: 1,
                color: Theme.of(context).hintColor.withOpacity(0.5),
                thickness: w(0.5),
              ),
            ),
          ],
        ),
        gapVertical(20),
        CustomButton(
          width: double.infinity,
          height: h(50),
          backgroundColor: Colors.white,
          elevation: 0,
          borderRadius: t(25),
          border: BorderSide(
            width: w(0.25),
            color: Theme.of(context).hintColor,
          ),
          onPressed: isLoading
              ? () {}
              : () {
                  FocusScope.of(context).unfocus();
                  // TODO: Handle Google sign in
                },
          child: ListTile(
            dense: true,
            visualDensity: VisualDensity.compact,
            contentPadding: gapSymmetric(horizontal: 20),
            leading: SvgPicture.asset( SvgIcons.assetsIconsGoogle, height: h(20)),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Continue with Google',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: h(14),
                  ),
                ),
              ],
            ),
          ),
        ),
        gapVertical(20),
        CustomButton(
          width: double.infinity,
          height: h(50),
          backgroundColor: Colors.white,
          elevation: 0,
          border: BorderSide(
            width: w(0.25),
            color: Theme.of(context).hintColor,
          ),
          borderRadius: t(25),
          onPressed: isLoading
              ? () {}
              : () {
                  FocusScope.of(context).unfocus();
                  // TODO: Handle Apple sign in
                },
          child: ListTile(
            dense: true,
            visualDensity: VisualDensity.compact,
            contentPadding: gapSymmetric(horizontal: 20),
            leading:  SvgPicture.asset( SvgIcons.assetsIconsApple, height: h(20)),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Continue with Apple',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: h(14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class BottomSignUpText extends StatelessWidget {
  final bool isLogin;
  const BottomSignUpText({super.key, this.isLogin = true});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: isLogin ? "I'm new to Job-Finder?  " : "Already have an account? ",
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.scrim,
              ),
            ),
            TextSpan(
              text: isLogin ? 'Sign Up' : 'Sign In',
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.scrim,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  FocusScope.of(context).unfocus();
                  if (isLogin) {
                    Push.to(route: '/signUpScreen');
                  } else {
                    Navigator.of(context).pop();
                  }
                },
            ),
          ],
        ),
      ),
    );
  }
}