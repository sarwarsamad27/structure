import 'package:marquee/marquee.dart';
import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class RoleView extends StatelessWidget {
  const RoleView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: SvgPicture.asset(AppAssets.icon.chandIcon),
            ),
            SvgPicture.asset(
              AppAssets.icon.appLogo,
              width: 240.w,
              height: 140.h,
            ),
            SvgPicture.asset(AppAssets.icon.alKareemIcon, width: 100.w),
            S.v10,
            SvgPicture.asset(AppAssets.icon.bismiIcon, width: 125.w),
            S.v20,
            Text(
              "In the name of Allah, the Most Gracious, the\nMost Merciful",
              style: context.titleMedium,
              textAlign: TextAlign.center,
            ),
            S.v20,
            Column(
              children: [
                CustomButton(
                  text: "Get Started",
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.loginView);
                  },
                ),
                S.v20,
                CustomButton(
                  isGradient: false,
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFFFFFFF)),
                  text: "Login as Student",
                  onTap: () =>
                      Navigator.pushNamed(context, RouteName.studentLoignView),
                ),
              ],
            ).paddingSymmetric(horizontal: 20.w),
          ],
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 25.h,
              child: Marquee(
                text: "Made with ❤️ for the Ummah • No Ads • Respectful Layout",
                style: context.labelMedium,
                scrollAxis: Axis.horizontal,
                blankSpace: 50.0,
                velocity: 40.0,
                startPadding: 25.0,
                pauseAfterRound: const Duration(seconds: 1),
              ),
            ),
            S.v20,
            RichText(
              text: TextSpan(
                text: 'Powered by',
                children: [
                  TextSpan(
                    text: ' KarsaazEBS',
                    style: context.labelMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ).paddingSymmetric(vertical: 20.h),
      ),
    );
  }
}
