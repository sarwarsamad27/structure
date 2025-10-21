import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/auth/widget/custom_auth_appbar_widget.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    return AppBackground(
      child: Scaffold(
        appBar: CustomAuthAppbarWidget(),
        backgroundColor: const Color(0x00000000),
        body: Column(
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
              style: context.labelMedium.copyWith(fontWeight: FontWeight.w400),
            ),
            S.v50,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Forget Password',
                  style: context.headlineMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                S.v30,
                AppTextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  hintText: 'Email',
                  headerText: 'Email',
                ),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: 20.w),
        bottomNavigationBar: CustomButton(
          text: 'Submit',
          onTap: () => Navigator.pushNamed(context, RouteName.otpView),
        ).paddingSymmetric(horizontal: 20.w, vertical: 20.h),
      ),
    );
  }
}
