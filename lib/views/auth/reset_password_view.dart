

// import 'package:quran_learning_app/utils/basic_exports.dart';

// class ResetPasswordView extends StatelessWidget {
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();

//   final ValueNotifier<bool> obsecurePassword = ValueNotifier(true);
//   final ValueNotifier<bool> obsecureConfirmPassword = ValueNotifier(true);
//   ResetPasswordView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       bottomNavigationBar:  Column(
//           children: [
//             // Image.asset(AppImages.homeIndicator),
//             10.h.verticalSpace,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Icon(
//                   Icons.arrow_back_ios,
//                   color: Colors.white,
//                   size: 24,
//                 ).inkWell(onTap: () => Navigator.pop(context)),
//                 Text(
//                   'RESET PASSWORD',
//                   style: context.titleMedium.copyWith(color: Colors.white),
//                 ),
//                 SizedBox(width: 24.w),
//               ],
//             ),
//             40.h.verticalSpace,
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                padding: EdgeInsets.only(
//           bottom: MediaQuery.of(context).viewInsets.bottom, // ✅ Push only content
//           top: 10.h,
//         ),
//                   child: Column(
//                     children: [
//                       ValueListenableBuilder<bool>(
//                         valueListenable: obsecurePassword,
//                         builder: (_, value, __) {
//                           return AppTextField(
//                              cursorColor: Colors.white,
//                             obsecureText: value,
//                             suffixIcon: GestureDetector(
//                               onTap: () {
//                                 obsecurePassword.value =
//                                     !obsecurePassword.value;
//                               },
//                               child: Icon(
//                                 value ? Icons.visibility_off : Icons.visibility,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             hintText: 'Enter your New Password',
//                             // prefixIcon: Image.asset(
//                             //   AppIcons.passwordPreIcon,
//                             //   height: 24.h,
//                             //   width: 24.w,
//                             // ),
//                             controller: passwordController,
//                             headerText: ' New Password',
//                             headerTextColor: Colors.white,
//                           );
//                         },
//                       ),
//                       20.h.verticalSpace,
//                       ValueListenableBuilder<bool>(
//                         valueListenable: obsecureConfirmPassword,
//                         builder: (_, value, __) {
//                           return AppTextField(
//                              cursorColor: Colors.white,
//                             obsecureText: value,
//                             suffixIcon: GestureDetector(
//                               onTap: () {
//                                 obsecureConfirmPassword.value =
//                                     !obsecureConfirmPassword.value;
//                               },
//                               child: Icon(
//                                 value ? Icons.visibility_off : Icons.visibility,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             hintText: 'Enter your Confirm New Password',
//                             // prefixIcon: Image.asset(
//                             //   AppIcons.passwordPreIcon,
//                             //   height: 24.h,
//                             //   width: 24.w,
//                             // ),
//                             controller: confirmPasswordController,
//                             headerText: 'Confirm New Password',
//                             headerTextColor: Colors.white,
//                           );
//                         },
//                       ),
//                       40.h.verticalSpace,
                  
//                       CustomButton(
//                         color: Colors.white,
//                         onTap: () {
//                           Navigator.pop(context);
//                           Navigator.pop(context);
//                         },
//                         text: 'Reset Now ',
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
    
            
//           ],
//         ).paddingSymmetric(horizontal: 20.w, vertical: 10.h),
//       ).gestureDetector(onTap: () => FocusScope.of(context).unfocus());
    
//   }
// }
