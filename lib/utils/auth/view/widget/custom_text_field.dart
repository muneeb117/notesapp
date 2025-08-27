import '../../../../core/routes/imports.dart';


class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final List<String>? autofillHints;
  final VoidCallback? onSuffixIconPressed;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.autofillHints,
    this.onSuffixIconPressed,
  });

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: w(1), color: AppColors.textFieldBorderEnd),
    );

    final focusBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(width: w(1), color: Theme.of(context).splashColor),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: h(14),
          ),
        ),
        gapVertical(10),
        TextFormField(
          controller: controller,
          autofillHints: autofillHints,
          obscureText: obscureText,
          cursorColor: Theme.of(context).primaryColor,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          style: Theme.of(context).textTheme.bodyLarge,
          validator: validator,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.labelLarge!.copyWith(
              fontWeight: FontWeight.w400,
              color: Theme.of(context).hintColor,
            ),
            fillColor: Theme.of(context).colorScheme.tertiary,
            border: border,
            enabledBorder: border,
            focusedBorder: focusBorder,
            contentPadding: gapSymmetric(horizontal: 12),
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

class EmailTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const EmailTextField({super.key, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Email',
      hintText: 'Email',
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      validator: validator,
      prefixIcon: Padding(
        padding: gapAll(14.0),
        child: SvgPicture.asset(
          SvgIcons.assetsIconsMail,
          height: h(20),
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.scrim,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class PasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool showPassword;
  final VoidCallback onTogglePassword;
  final String? Function(String?)? validator;

  const PasswordTextField({
    super.key,
    required this.controller,
    required this.showPassword,
    required this.onTogglePassword,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Password',
      hintText: 'Password',
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      obscureText: !showPassword,
      autofillHints: const [AutofillHints.password],
      validator: validator,
      prefixIcon: Padding(
        padding: gapAll(14.0),
        child: SvgPicture.asset(
          SvgIcons.assetsIconsLock,
          height: h(20),
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.scrim,
            BlendMode.srcIn,
          ),
        ),
      ),
      suffixIcon: IconButton(
        onPressed: onTogglePassword,
        icon: Icon(
          showPassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: t(20),
          color: Theme.of(context).colorScheme.scrim,
        ),
      ),
    );
  }
}

class ConfirmPasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextEditingController passwordController;
  final bool showPassword;
  final VoidCallback onTogglePassword;
  final String? Function(String?)? validator;

  const ConfirmPasswordTextField({
    super.key,
    required this.controller,
    required this.passwordController,
    required this.showPassword,
    required this.onTogglePassword,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Confirm Password',
      hintText: 'Re-enter your password',
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      obscureText: !showPassword,
      autofillHints: const [AutofillHints.password],
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return 'Please confirm your password';
            }
            if (value != passwordController.text) {
              return 'Passwords do not match';
            }
            return null;
          },
      prefixIcon: Padding(
        padding: gapAll(14.0),
        child: SvgPicture.asset(
           SvgIcons.assetsIconsLock,
          height: h(20),
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.scrim,
            BlendMode.srcIn,
          ),
        ),
      ),
      suffixIcon: IconButton(
        onPressed: onTogglePassword,
        icon: Icon(
          showPassword
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: t(20),
          color: Theme.of(context).colorScheme.scrim,
        ),
      ),
    );
  }
}

class NameTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const NameTextField({super.key, required this.controller, this.validator});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Name',
      hintText: 'Your full name',
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      validator: validator,
      prefixIcon: Padding(
        padding: gapAll(14.0),
        child: SvgPicture.asset(
           SvgIcons.assetsIconsMail,
          height: h(20),
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.scrim,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}

class ForgetPasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const ForgetPasswordTextField({
    super.key,
    required this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Email',
      hintText: 'Enter your email',
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.done,
      autofillHints: const [AutofillHints.email],
      validator: validator,
      prefixIcon: Padding(
        padding: gapAll(14.0),
        child: SvgPicture.asset(
           SvgIcons.assetsIconsMail,
          height: h(20),
          colorFilter: ColorFilter.mode(
            Theme.of(context).colorScheme.scrim,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
