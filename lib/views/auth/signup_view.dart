// ignore_for_file: file_names, deprecated_member_use

import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_background.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    return AppBackground(
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(
            Icons.arrow_back_ios,
          ).gestureDetector(onTap: () => Navigator.pop(context)),
          foregroundColor: const Color(0xffFFFFFF),
          backgroundColor: const Color(0x00000000),
        ),
        backgroundColor: const Color(0x00000000),
        body: SingleChildScrollView(
          physics: const RangeMaintainingScrollPhysics(),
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
              S.v30,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create an Account',
                    style: context.headlineSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  S.v30,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Name',
                    headerText: 'Name',
                  ),
                  S.v15,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Email Address',
                    headerText: 'Email address',
                  ),
                  S.v15,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Password',
                    headerText: 'Password',
                  ),
                  S.v15,
                  AppTextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'Confirm Password',
                    headerText: 'Confirm Password',
                  ),
                  S.v15,
                  // MyDropdownWidget(
                  //   options: ['Teacher', 'Parent', 'Student'],
                  //   selectedValue: '',
                  //   onChanged: (value) => print(value),
                  //   text: '- type -',
                  //   Header: 'Type',
                  //   // borderColor: Color(0xffFFFFFF),
                  //   // boderRadius: BorderRadius.circular(10),
                  //   // bgcolor: ,
                  // ),
                ],
              ),
              S.v20,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 120.w, child: CustomDivider()),

                  S.h10,
                  Text(
                    'OR',
                    style: context.labelMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  S.h10,
                  SizedBox(width: 120.w, child: CustomDivider()),
                ],
              ),
              S.v20,
              CustomButton(
                color: Colors.white,
                isGradient: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppAssets.icon.googleIcon, width: 26.w),
                    S.h10,
                    Text(
                      'Sign up with Google',
                      style: context.titleMedium.copyWith(
                        color: const Color(0xff62A79D),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                onTap: () {},
              ),
              S.v30,
              CustomButton(text: 'Login', onTap: () {}),
            ],
          ).paddingSymmetric(horizontal: 20.w, vertical: 25.h),
        ),
      ),
    );
  }
}
