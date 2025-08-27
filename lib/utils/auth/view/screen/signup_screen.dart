import 'package:profile_assistant/core/global/function/validator.dart';
import 'package:profile_assistant/utils/auth/view/widget/social_login.dart';
import 'package:profile_assistant/utils/auth/view/widget/custom_text_field.dart';
import 'package:provider/provider.dart';

import '../../../../core/global/function/gap.dart';
import '../../../../core/global/function/resize.dart';
import '../../../../core/global/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import '../provider/login_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(),
      child: Consumer<LoginProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: gapSymmetric(horizontal: 20),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                gapVertical(30),
                                Text(
                                  'Join Us Today',
                                  style: Theme.of(context).textTheme.titleLarge!
                                      .copyWith(fontWeight: FontWeight.w600),
                                ),
                                gapVertical(30),
                                NameTextField(controller: _nameController),
                                gapVertical(10),
                                EmailTextField(
                                  controller: _emailController,
                                  validator: Validators.email,
                                ),
                                gapVertical(10),
                                PasswordTextField(
                                  controller: _passwordController,
                                  showPassword: provider.showPassword,
                                  onTogglePassword: provider.toggleShowPassword,
                                  validator: Validators.password,
                                ),
                                gapVertical(10),
                                ConfirmPasswordTextField(
                                  controller: _confirmPasswordController,
                                  passwordController: _passwordController,
                                  showPassword: provider.showConfirmPassword,
                                  onTogglePassword: provider.toggleShowConfirmPassword,
                                ),
                                gapVertical(20),
                              CustomButton(
                                width: double.infinity,
                                height: h(50),
                                backgroundColor: Theme.of(
                                  context,
                                ).primaryColor,
                                elevation: 0,
                                borderRadius: t(10),
                                onPressed: provider.isLoading
                                    ? () {}
                                    : () {
                                        FocusScope.of(context).unfocus();
                                        if (_formKey.currentState?.validate() ?? false) {
                                          provider.handleLogin(
                                            _emailController.text,
                                            _passwordController.text,
                                          );
                                        }
                                      },
                                child: Text(
                                 provider.isLoading ? 'Loading...' : 'Sign In',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                              ),
                              SocialLogin(
                                isLoading: provider.isLoading,
                              ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: gapSymmetric(horizontal: 20, vertical: 20),
                    child: const BottomSignUpText(isLogin: false),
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
