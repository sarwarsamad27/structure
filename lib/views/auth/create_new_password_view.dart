import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/auth/widget/custom_auth_appbar_widget.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class CreateNewPasswordView extends StatelessWidget {
  const CreateNewPasswordView({super.key});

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
            Text(
              'Create new password',
              style: context.headlineSmall.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            S.v15,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                S.v30,
                AppTextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  hintText: 'Create new password',
                  headerText: 'Create new password',
                ),
                S.v20,
                AppTextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  hintText: 'Confirm password',
                  headerText: 'Confirm password',
                ),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: 20.w),
        bottomNavigationBar: CustomButton(
          text: 'Confirm',

          onTap: () => showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                height: 250.h,
                width: double.infinity,
                color: context.primary,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Password change\nsuccessfully',
                      textAlign: TextAlign.center,
                      style: context.headlineSmall.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    CustomButton(
                      text: 'Confirm',

                      onTap: () => Navigator.pushReplacementNamed(
                        context,
                        RouteName.loginView,
                      ),
                    ),
                  ],
                ).paddingSymmetric(horizontal: 20.w),
              );
            },
          ),
        ).paddingSymmetric(horizontal: 20.w, vertical: 20.h),
      ),
    );
  }
}
