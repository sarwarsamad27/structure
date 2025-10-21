import 'dart:developer';

enum VerificationFlow { signUp, forgotPassword }

enum UserRole { user, coach }



class G {
  static final G _instance = G._internal();
  factory G() => _instance;
  G._internal();

  UserRole _user = UserRole.coach;
  UserRole get user => _user;

  set user(UserRole newRole) {
    _user = newRole;
    log(user.toString());
  }

  VerificationFlow _flow = VerificationFlow.signUp;
  // ignore: unnecessary_getters_setters
  VerificationFlow get flow => _flow;

  set flow(VerificationFlow newFlow) {
    _flow = newFlow;
  }
}
