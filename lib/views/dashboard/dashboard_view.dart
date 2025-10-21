// ignore_for_file: deprecated_member_use

import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/dashboard/widget/custom_appbar_container_widget.dart';
import 'package:structure/views/dashboard/widget/custom_dashboard_app_bar.dart';
import 'package:structure/views/dashboard/widget/custom_dashboard_container_widget.dart';
import 'package:structure/views/leaderBoard/widgets/xp_progress_bar.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final reminders = [
      {
        'icon': AppAssets.icon.clockIcon,
        'title': '12',
        'subTitle': 'Learned Words\nToday',
      },
      {
        'icon': AppAssets.icon.bookIcon,
        'title': '24',
        'subTitle': 'Learn Words in\nTotal',
      },
    ];
    return Scaffold(
      appBar: CustomAppBarWidget(
        height: 240.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            S.v10,
            Row(
              children: [
                CircleAvatar(radius: 28.w).gestureDetector(
                  onTap: () => Navigator.pushReplacementNamed(
                    context,
                    RouteName.profileView,
                  ),
                ),
                S.h15,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Assalamualaikum, Hassaan',
                      style: context.labelSmall.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Parent . 14 hijri 1990',
                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                SvgPicture.asset(AppAssets.icon.searchIcon),
              ],
            ),
            S.v30,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(reminders.length, (index) {
                final remind = reminders[index];
                return CustomAppbarContainerWidget(
                  icon: remind['icon']!,
                  title: remind['title']!,
                  subtitle: remind['subTitle']!,
                );
              }),
            ),
          ],
        ).paddingSymmetric(horizontal: 25.w),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          S.v20,
          CustomAppBarWidget(
            isImageBigger: false,
            containerHeight: 125.h,
            borderRadius: BorderRadius.circular(15),
            containerWidth: double.infinity,
            height: 250.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resume',
                      style: context.labelSmall.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    S.v10,
                    Text(
                      'Ar-Rehman',
                      style: context.labelMedium.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    S.v5,
                    Text(
                      'Verse No:1',
                      style: context.labelSmall.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    S.v5,
                    Row(
                      children: [
                        Text('Continue Learning ', style: context.labelMedium),
                        Icon(Icons.arrow_forward_ios, size: 14.w),
                      ],
                    ),
                  ],
                ),
                Image.asset(AppAssets.images.lanternimage, height: 110.h),
              ],
            ).paddingSymmetric(horizontal: 24.w),
          ),
          S.v15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomDashboardContainerWidget(
                imagePath: AppAssets.icon.qaidaIcon,
                title: 'Qaida',
                subTitle: 'Al Qaida Learning',
              ).gestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  RouteName.learnQaidaScreen,
                ),
              ),
              CustomDashboardContainerWidget(
                imagePath: AppAssets.icon.dashboardAlKareemIcon,
                title: 'Quran',
                subTitle: 'Understanding of Quran',
                
              ),
            ],
          ),
          S.v15,
          Text(
            'Leaderboard',
            style: context.titleMedium.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 20.h,
              color: context.onSecondary,
            ),
          ),
          S.v15,
        
            XPProgressBar(
             rank: "Silver 1",
             currentXP: 250,
             totalXP: 1500,
           ).gestureDetector(
              onTap: () => Navigator.pushNamed(
               context,
               RouteName.leaderBoardView,
             ),
           ),
         

//           LeaderboardItem(
//   rank: 'Gold',
//   name: 'Fatima',
//   xp: 1250,
//   color: Colors.amber,
 
// ),
// LessonProgressCard(
//   hurf: "sd",
//   lessonNumber: 1,
//   title: 'Alphabets',
//   subtitle: 'Single lesson',
//   arabicText: 'اب',
//   progress: 0.25,
// ),
        ],
      ).paddingSymmetric(horizontal: 20.w),
    );
  }
}
