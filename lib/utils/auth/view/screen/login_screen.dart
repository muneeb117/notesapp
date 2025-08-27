


import '../../../../core/routes/imports.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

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
                                  'Login',
                                  style: Theme.of(context).textTheme.titleLarge!
                                      .copyWith(fontWeight: FontWeight.w600),
                                ),
                                gapVertical(30),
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: h(24),
                                        width: h(24),
                                        child: Checkbox(
                                          value: provider.rememberMe,
                                          onChanged: provider.toggleRememberMe,
                                          activeColor: Theme.of(context).primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          side: BorderSide(
                                            color: Theme.of(context).hintColor,
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                      gapHorizontal(8),
                                      Text(
                                        'Remember me',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF6C7278),
                                            ),
                                      ),
                                    ],
                                  ),
                                  TextButton(
                                    onPressed: () {
                                       Push.to(route: '/forgetPasswordScreen');
                                    },
                                    child: Text(
                                      'Forgot Password?',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!
                                          .copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: Theme.of(context).colorScheme.scrim,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              gapVertical(10),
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
                                        // if (_formKey.currentState?.validate() ?? false) {
                                        //   provider.handleLogin(
                                        //     _emailController.text,
                                        //     _passwordController.text,
                                        //   );
                                        // }
                                        Push.to(route: '/homeScreen');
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
                    child: const BottomSignUpText(isLogin: true),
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
