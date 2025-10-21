import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/auth/widget/custom_auth_appbar_widget.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class StudentSetPasswordView extends StatelessWidget {
  const StudentSetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    return AppBackground(
      child: Scaffold(
        appBar: CustomAuthAppbarWidget(),
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              SvgPicture.asset(
                AppAssets.icon.bismiIcon,
                fit: BoxFit.cover,
                height: 45.h,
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
                    'Set Password',
                    style: context.headlineSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  S.v30,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'password',
                    headerText: 'Password',
                  ),
                  S.v20,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'confirm password',
                    headerText: 'Confirm password',
                  ),
                ],
              ),
              S.v40,
              CustomButton(
                text: 'Register',

                onTap: () =>
                    Navigator.pushReplacementNamed(context, RouteName.roleView),
              ),
            ],
          ).paddingSymmetric(horizontal: 20.w),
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
              height: 10.h,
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
        ).paddingSymmetric(vertical: 20.h),
      ),
    );
  }
}
