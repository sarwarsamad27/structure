import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/dashboard/widget/custom_dashboard_app_bar.dart';
import 'package:structure/views/profile_view/widget/profile_container_widget.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        isImageInBackground: false,
        height: 132.h,
        containerHeight: 132.h,
        child: Row(
          children: [
            Container(
              height: 44.h,
              width: 44.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Color(0xff349591),
                  size: 16.h,
                ),
              ),
            ),
            S.h10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Profile & Setting',
                  style: context.labelLarge.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text('Lorem ipsum', style: context.labelMedium),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: 20.w, vertical: 12.h),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ProfileContainerWidget(
            title: 'Edit profile',
            leadingIcon: Icons.person,
          ).gestureDetector(
            onTap: () => Navigator.pushReplacementNamed(
              context,
              RouteName.editProfileView,
            ),
          ),
          ProfileContainerWidget(
            title: 'Language',
            leadingIcon: Icons.language,
          ),
          ProfileContainerWidget(
            title: 'Notifications',
            leadingIcon: Icons.notifications_none,
          ),
          ProfileContainerWidget(
            title: 'Feedback',
            leadingIcon: Icons.feedback_outlined,
          ),
          ProfileContainerWidget(
            title: 'Rate us',
            leadingIcon: Icons.star_border,
          ),
          ProfileContainerWidget(title: 'Share', leadingIcon: Icons.share),
          ProfileContainerWidget(
            title: 'Privacy policy',
            leadingIcon: Icons.privacy_tip_outlined,
          ),
          ProfileContainerWidget(
            title: 'Terms & Conditions',
            leadingIcon: Icons.satellite_alt_sharp,
          ),
          ProfileContainerWidget(
            title: 'Acknowledgements',
            leadingIcon: Icons.satellite_alt_sharp,
          ),
          ProfileContainerWidget(
            title: 'Logout',
            leadingIcon: Icons.logout,
            iconColor: const Color(0xFFFF0000),
          ),
          ProfileContainerWidget(
            title: 'Delete acount',
            titleColor: const Color(0xFFFF0000),
            color: const Color(0xFFFF0000).withOpacity(0.15),
            leadingIcon: Icons.delete,
            iconColor: const Color(0xFFFF0000),
          ),
        ],
      ).paddingSymmetric(horizontal: 20.w, vertical: 12.h),
    );
  }
}
