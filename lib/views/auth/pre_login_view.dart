

// import 'package:quran_learning_app/utils/basic_exports.dart';

// class PreLoginView extends StatelessWidget {
//   const PreLoginView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         image: DecorationImage(
//           fit: BoxFit.cover,
//           image: AssetImage(AppImages.splashBackground),
//           colorFilter: ColorFilter.mode(
//             Colors.black.withOpacity(0.8),
//             BlendMode.srcOver,
//           ),
//         ),
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.transparent,
//         bottomNavigationBar: CustomContainer(
//           height: 429.h,
//           child: Column(
//             children: [
//               Image.asset(AppImages.homeIndicator),
//               10.h.verticalSpace,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Icon(
//                     Icons.arrow_back_ios,
//                     color: Colors.white,
//                     size: 24,
//                   ).inkWell(onTap: () => Navigator.pop(context)),
//                   Text(
//                     'PRE LOGIN',
//                     style: context.titleMedium.copyWith(color: Colors.white),
//                   ),
//                   SizedBox(width: 24.w),
//                 ],
//               ),
//               40.h.verticalSpace,
//               CustomButton(
//                 color: Colors.white,
//                 onTap: () {
//                   Navigator.pushNamed(context, RoutesName.logIn);
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset(
//                       AppIcons.preloginEmailIcon,
//                       width: 24.w,
//                       height: 24.h,
//                     ),
//                     20.w.horizontalSpace,
//                     Text(
//                       'Sign-In With Email Address',
//                       style: context.bodySmall.copyWith(
//                         color: AppColor.lightScheme.tertiary,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               20.h.verticalSpace,
//               CustomButton(
//                 color: Colors.white,
//                 onTap: () {
//                   if (G().user == UserRole.coach) {
//                     Navigator.pushNamed(
//                       context,
//                       RoutesName.create_profile1_view,
//                     );
//                   } else if (G().user == UserRole.user) {
//                     Navigator.pushNamed(context, RoutesName.createProfile);
//                   }
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset(
//                       AppIcons.preloginFacebookIcon,
//                       width: 24.w,
//                       height: 24.h,
//                     ),
//                     20.w.horizontalSpace,
//                     Text(
//                       'Sign-In With Facebook',
//                       style: context.bodySmall.copyWith(
//                         color: AppColor.lightScheme.tertiary,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               20.h.verticalSpace,
//               CustomButton(
//                 color: Colors.white,
//                 onTap: () {
//                   if (G().user == UserRole.coach) {
//                     Navigator.pushNamed(
//                       context,
//                       RoutesName.create_profile1_view,
//                     );
//                   } else if (G().user == UserRole.user) {
//                     Navigator.pushNamed(
//                       context,
//                       RoutesName.createProfile,
//                     );
//                   }
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset(
//                       AppIcons.preloginGoogleIcon,
//                       width: 24.w,
//                       height: 24.h,
//                     ),
//                     20.w.horizontalSpace,
//                     Text(
//                       'Sign-In With Google',
//                       style: context.bodySmall.copyWith(
//                         color: AppColor.lightScheme.tertiary,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               50.h.verticalSpace,
//               Text(
//                 'By signing-in, you agree to our',
//                 style: context.labelLarge.copyWith(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Terms & Conditions ',
//                     style: context.labelLarge.copyWith(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       decoration: TextDecoration.underline,
//                       decorationColor: Colors.white,
//                       decorationThickness: 1.5,
//                     ),
//                   ).inkWell(
//                     onTap:
//                         () => Navigator.pushNamed(
//                           context,
//                           RoutesName.agreement,
//                           arguments: {"index": 0},
//                         ),
//                   ),
//                   5.w.horizontalSpace,
//                   Text(
//                     '|',
//                     style: context.labelLarge.copyWith(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                   5.w.horizontalSpace,
//                   Text(
//                     'Privacy Policy',
//                     style: context.labelLarge.copyWith(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       decoration: TextDecoration.underline,
//                       decorationColor: Colors.white,
//                       decorationThickness: 1.5,
//                     ),
//                   ).inkWell(
//                     onTap: () {
//                       Navigator.pushNamed(
//                         context,
//                         RoutesName.agreement,
//                         arguments: {"index": 1},
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ],
//           ).paddingSymmetric(horizontal: 20.w, vertical: 10.h),
//         ),
//       ),
//     );
//   }
// }
