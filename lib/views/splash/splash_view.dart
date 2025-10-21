import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';
import 'package:marquee/marquee.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, RouteName.onBoardingView);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: SvgPicture.asset(AppAssets.icon.chandIcon),
            ),
            S.v10,
            SvgPicture.asset(AppAssets.icon.appLogo, width: 240.w),
            SvgPicture.asset(AppAssets.icon.alKareemIcon, width: 75.w),
            S.v10,
            SvgPicture.asset(AppAssets.icon.bismiIcon, width: 125.w),
            S.v20,
            Text(
              "In the name of Allah, the Most Gracious, the\nMost Merciful",
              style: context.labelMedium.copyWith(fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
          ],
        ).paddingSymmetric(vertical: 25.h),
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
                velocity: 50.0,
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
