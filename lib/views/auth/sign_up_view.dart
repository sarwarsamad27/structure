// import 'package:quran_learning_app/utils/basic_exports.dart';
// import 'package:quran_learning_app/utils/global.dart';

// class SignUpView extends StatelessWidget {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();
//   final ValueNotifier<bool> switchNotifier = ValueNotifier<bool>(false);
//   final ValueNotifier<bool> obsecurePassword = ValueNotifier(true);
//   final ValueNotifier<bool> obsecureConfirmPassword = ValueNotifier(true);
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   final ValueNotifier<bool> isSelected = ValueNotifier<bool>(false);
//   SignUpView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: true,
//       backgroundColor: Colors.transparent,
//       bottomNavigationBar: Column(
//         children: [
//           // Image.asset(AppImages.homeIndicator),
//           10.h.verticalSpace,
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Icon(Icons.arrow_back_ios, color: Colors.white, size: 24).inkWell(
//                 onTap: () {
//                   // FocusScope.of(context).unfocus();
//                   Navigator.pop(context);
//                 },
//               ),
//               Text(
//                 'SIGN UP',
//                 style: context.titleMedium.copyWith(color: Colors.white),
//               ),
//               SizedBox(width: 24.w),
//             ],
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.only(
//                   bottom: MediaQuery.of(
//                     context,
//                   ).viewInsets.bottom, // ✅ Push only content
//                   top: 10.h,
//                 ),
//                 child: Form(
//                   key: _formKey,
//                   autovalidateMode: AutovalidateMode.onUnfocus,
//                   child: Column(
//                     children: [
//                       40.h.verticalSpace,
//                       AppTextField(
//                         keyboardType: TextInputType.emailAddress,
//                         controller: emailController,
//                         validate: (value) {
//                           final email = value?.trim() ?? '';
//                           final emailValid = RegExp(
//                             r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+$",
//                           ).hasMatch(email);

//                           if (email.isEmpty) {
//                             return 'Please enter email';
//                           } else if (!emailValid) {
//                             return 'Enter a valid email';
//                           }
//                           return null;
//                         },
//                         headerText: 'Email Address',
//                         headerTextColor: Colors.white,
//                         cursorColor: Colors.white,
//                         hintText: 'Enter your Email Address',
//                         // prefixIcon: Image.asset(
//                         //   AppIcons.emailPreIcon,
//                         //   height: 24.h,
//                         //   width: 24.w,
//                         // ),
//                       ),
//                       20.h.verticalSpace,
//                       ValueListenableBuilder<bool>(
//                         valueListenable: obsecurePassword,
//                         builder: (_, value, __) {
//                           return AppTextField(
//                             cursorColor: Colors.white,
//                             validate: (value) {
//                               if (value == null || value.trim().isEmpty) {
//                                 return "Please enter password";
//                               } else if (value.trim().length < 8) {
//                                 return "Password should be minimum 8 characters";
//                               }
//                               return null;
//                             },

//                             // validate: validatePassword(),
//                             //onChange: validateConfirmPassword(),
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
//                             hintText: 'Enter your Password',
//                             // prefixIcon: Image.asset(
//                             //   AppIcons.passwordPreIcon,
//                             //   height: 24.h,
//                             //   width: 24.w,
//                             // ),
//                             controller: passwordController,
//                             headerText: 'Password',
//                             headerTextColor: Colors.white,
//                           );
//                         },
//                       ),
//                       20.h.verticalSpace,
//                       ValueListenableBuilder<bool>(
//                         valueListenable: obsecureConfirmPassword,
//                         builder: (_, value, __) {
//                           return AppTextField(
//                             cursorColor: Colors.white,
//                             validate: (value) {
//                               if (value == null || value.trim().isEmpty) {
//                                 return "Please enter confirm password";
//                               } else if (value.trim() !=
//                                   passwordController.text.trim()) {
//                                 return "Passwords don't match";
//                               }
//                               return null;
//                             },

//                             //   validate: validateConfirmPassword(),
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
//                             hintText: 'Enter your Confirm Password',
//                             // prefixIcon: Image.asset(
//                             //   AppIcons.passwordPreIcon,
//                             //   height: 24.h,
//                             //   width: 24.w,
//                             // ),
//                             controller: confirmPasswordController,
//                             headerText: 'Confirm Password',
//                             headerTextColor: Colors.white,
//                           );
//                         },
//                       ),

//                       10.h.verticalSpace,
//                       Row(
//                         children: [
//                           // CustomCheckbox(),
//                           Text(
//                             'I agree to the ',
//                             style: context.bodySmall.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           5.w.horizontalSpace,
//                           Text(
//                             'Terms & Conditions ',
//                             style: context.labelLarge.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               decoration: TextDecoration.underline,
//                               decorationColor: Colors.white,
//                               decorationThickness: 1.5,
//                             ),
//                           ).inkWell(
//                             onTap: () {},
//                             // () => Navigator.pushNamed(
//                             //   context,
//                             //   RoutesName.agreement,
//                             //   arguments: {"index": 0},
//                             // ),
//                           ),
//                           5.w.horizontalSpace,
//                           Text(
//                             '|',
//                             style: context.labelLarge.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                           5.w.horizontalSpace,
//                           Text(
//                             'Privacy Policy',
//                             style: context.labelLarge.copyWith(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               decoration: TextDecoration.underline,
//                               decorationColor: Colors.white,
//                               decorationThickness: 1.5,
//                             ),
//                           ).inkWell(
//                             onTap: () {
//                               // Navigator.pushNamed(
//                               //   context,
//                               //   RoutesName.agreement,
//                               //   arguments: {"index": 1},
//                               // );
//                             },
//                           ),
//                         ],
//                       ),
//                       20.h.verticalSpace,
//                       CustomButton(
//                         color: Colors.white,
//                         onTap: () {
//                           // All fields are valid — proceed
//                           G().flow = VerificationFlow.signUp;
//                           // Navigator.pushNamed(
//                           //   context,
//                           //   RoutesName.otpView,
//                           //   arguments: VerificationFlow.signUp,
//                           // );
//                         },

//                         // If invalid, error messages will show automatically
//                         text: 'Sign Up ',
//                       ),

//                       //40.h.verticalSpace,
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "You Already Have An Account?",
//                 style: context.labelLarge.copyWith(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               10.w.horizontalSpace,
//               Text(
//                 'Sign In',
//                 style: context.labelLarge.copyWith(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   decoration: TextDecoration.underline,
//                   decorationColor: Colors.white,
//                   decorationThickness: 1.5,
//                 ),
//               ).inkWell(onTap: () => Navigator.pop(context)),
//             ],
//           ),
//           20.h.verticalSpace,
//         ],
//       ).paddingSymmetric(horizontal: 20.w, vertical: 10.h),
//     ).gestureDetector(onTap: () => FocusScope.of(context).unfocus());
//   }
// }
