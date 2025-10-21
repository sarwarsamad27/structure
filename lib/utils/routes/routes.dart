// ignore_for_file: library_prefixes

import 'package:flutter/material.dart';
import 'package:structure/utils/routes/route_name.dart';
import 'package:structure/views/auth/create_new_password_view.dart';
import 'package:structure/views/auth/forget_password_view.dart';
import 'package:structure/views/auth/login_view.dart';
import 'package:structure/views/auth/otp_view.dart';
import 'package:structure/views/auth/signup_view.dart';
import 'package:structure/views/auth/student_login_view.dart';
import 'package:structure/views/auth/student_set_password_view.dart';
import 'package:structure/views/dashboard/dashboard_view.dart';
import 'package:structure/views/leaderBoard/leaderBoard_view.dart';
import 'package:structure/views/leaderBoard/learnQaida_view.dart';
import 'package:structure/views/profile_view/edit_profile_view.dart';
import 'package:structure/views/profile_view/profile_view.dart';
import 'package:structure/views/splash/onboarding_view.dart';
import 'package:structure/views/splash/role_view.dart';
import 'package:structure/views/splash/splash_view.dart';
import 'package:structure/views/splash/subscription_view.dart';

class Routes {
  static Route<MaterialPageRoute>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash
      case RouteName.splash:
        return pushTo(const SplashView());
      case RouteName.roleView:
        return pushTo(const RoleView());
      case RouteName.onBoardingView:
        return pushTo(const OnboardingView());
      case RouteName.subscriptionView:
        return pushTo(const SubscriptionView());
      case RouteName.loginView:
        return pushTo(const LoginView());
      case RouteName.signupView:
        return pushTo(const SignUpView());
      case RouteName.studentLoignView:
        return pushTo(const StudentLoginView());
      case RouteName.studentSetPasswordView:
        return pushTo(const StudentSetPasswordView());
      case RouteName.forgetPasswordView:
        return pushTo(const ForgetPasswordView());
      case RouteName.otpView:
        return pushTo(const OtpView());
      case RouteName.createNewPasswordView:
        return pushTo(const CreateNewPasswordView());
        case RouteName.dashboardView:
        return pushTo(const DashboardView());
      case RouteName.profileView:
        return pushTo(const ProfileView());
      case RouteName.editProfileView:
        return pushTo(const EditProfileView());
      case RouteName.leaderBoardView:
        return pushTo(const LeaderBoardView());
        case RouteName.learnQaidaScreen:
        return pushTo(const LearnQaidaScreen());

      default:
        return pushTo(
          const Scaffold(body: Center(child: Text("No Route Defined"))),
        );
    }
  }

  static Route<MaterialPageRoute<dynamic>>? pushTo(Widget screen) =>
      MaterialPageRoute(builder: (context) => screen);
}
