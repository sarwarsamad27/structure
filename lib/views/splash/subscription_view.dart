// ignore_for_file: deprecated_member_use
import 'package:flutter/services.dart';
import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class SubscriptionView extends StatelessWidget {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptions = [
      {
        'icon': Icons.star,
        'title': 'Free',
        'subTitle': 'lorem ipsum',
        'price': '\$ 0',
      },
      {
        'icon': Icons.workspace_premium_rounded,
        'title': 'Pro',
        'subTitle': 'lorem ipsum',
        'price': '\$ 5',
      },
      {
        'icon': Icons.star,
        'title': 'Donor',
        'subTitle': 'lorem ipsum',
        'price': 'Apply',
      },
    ];
    return AppBackground(
      isImageInBackground: false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          
          backgroundColor: Colors.transparent,
          elevation: 0,

          automaticallyImplyLeading: false,
          actions: [
            Text('Skip', style: context.labelMedium.copyWith())
                .paddingSymmetric(horizontal: 20.w)
                .gestureDetector(
                  onTap: () => Navigator.pushNamed(context, RouteName.roleView),
                ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    AppAssets.images.alQuranImage,
                    height: 136.h,
                    width: 226.w,
                  ),
                  Positioned(
                    top: 80.h,
                    child: SvgPicture.asset(
                      AppAssets.icon.starsIcon,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
              S.v10,
              Text(
                'Choose Your Plan',
                style: context.headlineSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              S.v20,
              ...List.generate(
                6,
                (index) => Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 6.h,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.verified, color: Color(0xFFFFFFFF)),
                      S.h10,
                      Text(
                        'lorem ipsum',
                        style: context.labelMedium.copyWith(),
                      ),
                    ],
                  ),
                ),
              ),
              S.v30,
              Column(
                children: List.generate(subscriptions.length, (index) {
                  final sub = subscriptions[index];
                  return Column(
                    children: [
                      SubscriptionContainer(
                        icon: sub['icon'] as IconData,
                        title: sub['title'] as String,
                        subTitle: sub['subTitle'] as String,
                        price: sub['price'] as String,
                      ),
                      if (index != subscriptions.length - 1) S.v10,
                    ],
                  );
                }),
              ).paddingSymmetric(horizontal: 20.w),
            ],
          ),
        ),
        bottomNavigationBar: CustomButton(
          text: 'Confirm',

          onTap: () {
            Navigator.pushNamed(context, RouteName.roleView);
          },
        ).paddingSymmetric(horizontal: 20.w, vertical: 25.h),
      ),
    );
  }
}

class SubscriptionContainer extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subTitle;
  final String price;

  const SubscriptionContainer({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withOpacity(0.25),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white),
        image: DecorationImage(
          image: AssetImage(AppAssets.images.buttonBackgroungImage),
          fit: BoxFit.cover,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Container(
            height: 50.h,
            width: 50.w,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white),
            ),
            child: Icon(icon, color: Colors.white, size: 24.w),
          ),
          S.h10,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.titleMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                subTitle,
                style: context.labelMedium.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            price,
            style: context.labelMedium.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
