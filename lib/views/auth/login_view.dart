import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/auth/widget/custom_auth_appbar_widget.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    return AppBackground(
      child: Scaffold(
        appBar: CustomAuthAppbarWidget(),
        backgroundColor: const Color(0x00000000),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SvgPicture.asset(
                  AppAssets.icon.bismiIcon,
                  fit: BoxFit.cover,
                  height: 40.h,
                ),
                S.v15,
                Text(
                  '“In the name of Allah, the Most Gracious, the \nMost Merciful”',
                  textAlign: TextAlign.center,
                  style: context.labelMedium.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                S.v30,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Login',
                      style: context.headlineSmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    S.v30,
                    AppTextField(
                      headerText: "Email",
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      hintText: 'Email',
                    ),
                    S.v15,
                    AppTextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      hintText: 'Password',
                      headerText: 'Password',
                    ),
                    S.v15,
                    Align(
                      alignment: Alignment.topRight,
                      child:
                          Text(
                            'Forgot password ?',
                            style: context.labelMedium.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ).gestureDetector(
                            onTap: () => Navigator.pushNamed(
                              context,
                              RouteName.forgetPasswordView,
                            ),
                          ),
                    ),
                  ],
                ),
                S.v30,
                CustomButton(
                  text: 'Login',
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      RouteName.dashboardView,
                    );
                  },
                ),
                S.v30,
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Don’t have an account ? ',
                        style: context.labelMedium.copyWith(
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: 'REGISTER',
                        style: context.labelMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.underline,
                          decorationColor: context.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ).gestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, RouteName.signupView),
                ),
                S.v20,
                Text(
                  'OR',
                  style: context.labelMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                S.v20,
                CustomButton(
                  color: Colors.white,
                  isGradient: false,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(AppAssets.icon.googleIcon, width: 26.w),
                      S.h10,
                      Text(
                        'Sign in with Google',
                        style: context.titleMedium.copyWith(
                          color: const Color(0xff62A79D),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
                S.v10,
              ],
            ).paddingSymmetric(horizontal: 20.w),
          ),
        ),
        bottomNavigationBar: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Terms of service',
              style: context.labelMedium.copyWith(
                decoration: TextDecoration.underline,
                decorationColor: context.onPrimary,
              ),
            ),
            S.h10,
            SizedBox(
              height: 10,
              child: VerticalDivider(
                color: const Color(0xFFFFFFFF),
                thickness: 1,
              ),
            ),
            S.h10,
            Text(
              'Privacy Policy',
              style: context.labelMedium.copyWith(
                decoration: TextDecoration.underline,
                decorationColor: context.onPrimary,
              ),
            ),
          ],
        ).paddingSymmetric(vertical: 25.h),
      ),
    );
  }
}
