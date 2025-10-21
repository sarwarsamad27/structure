// ignore_for_file: deprecated_member_use

import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': AppAssets.images.kidImage,
      'title': 'Step-by-Step Learning',
      'description':
          'Master Arabic letters, words, and meanings\nat your own pace with guided lessons and\ninteractive exercises.',
    },
    {
      'image': AppAssets.images.holyBook,
      'title': 'Different Languages',
      'description': 'Learn Quran with ease in your own language',
    },
    {
      'image': AppAssets.images.holyBook,
      'title': 'Lorem ipsum',
      'description': 'Learn Quran with ease in your own language',
    },
  ];

  void _nextPage(BuildContext context) {
    if (_currentIndex == _pages.length - 1) {
      Navigator.pushReplacementNamed(context, RouteName.subscriptionView);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      isImageInBackground: false,
      child: Scaffold(
        backgroundColor: const Color(0x00000000),
        body: Stack(
          children: [
            Align(
              alignment: const Alignment(0, -1.3),
              child: Image.asset(
                AppAssets.icon.onboardingGif,
                height: 329.h,
                width: 353.w,
              ),
            ),
            Positioned(
              top: 180.h,
              left: 30.w,
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.icon.starsIcon, fit: BoxFit.none),
                  SvgPicture.asset(AppAssets.icon.starsIcon, fit: BoxFit.none),
                ],
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(page['image']!, height: 265.h, width: 265.w),
                      S.v10,
                      Text(
                        page['title']!,
                        style: context.headlineSmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      S.v10,
                      Text(
                        page['description']!,
                        textAlign: TextAlign.center,
                        style: context.titleSmall.copyWith(
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Positioned(
              bottom: 180.h,
              left: 0.w,
              right: 0.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (index) => AnimatedContainer(
                    curve: Curves.easeInOut,
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 12.h,
                    width: 12.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _currentIndex == index
                            ? Colors.white
                            : Colors.transparent,
                      ),
                      gradient: _currentIndex == index
                          ? context.gradientTheme.primaryGradient
                          : null,
                      shape: BoxShape.circle,
                      color: _currentIndex == index
                          ? context.primary
                          : const Color(0xffFFFFFF),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 40.h,
              left: 25.w,
              right: 25.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _currentIndex == 0
                      ? SizedBox.shrink()
                      : Text(
                          'Back',
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.w300,
                          ),
                        ).gestureDetector(onTap: () => _previousPage()),
                  CustomButton(
                    height: 32.h,
                    width: 86.w,
                    isGradient: false,
                    color: const Color(0xffFFFFFF).withOpacity(0.3),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Next  ',
                          style: context.titleMedium.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 12.h,
                          color: const Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                    onTap: () {
                      _nextPage(context);
                    },
                  ),
                ],
              ),
            ),
            Positioned(
              top: 60.h,
              right: 25.w,
              child: Text('Skip', style: context.labelMedium).gestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, RouteName.subscriptionView),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
