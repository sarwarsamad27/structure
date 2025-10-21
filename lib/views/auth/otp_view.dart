import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/auth/widget/custom_auth_appbar_widget.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        appBar: CustomAuthAppbarWidget(),
        backgroundColor: const Color(0x00000000),
        body: Center(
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
              S.v50,
              Text(
                'Enter your OTP',
                style: context.headlineSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              S.v30,
              Text(
                'abc@gmail.com',
                style: context.labelMedium.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: 20.w),
        ),
        bottomNavigationBar: CustomButton(
          text: 'Verify OTP',

          onTap: () =>
              Navigator.pushNamed(context, RouteName.createNewPasswordView),
        ).paddingSymmetric(horizontal: 20.w, vertical: 20.h),
      ),
    );
  }
}
