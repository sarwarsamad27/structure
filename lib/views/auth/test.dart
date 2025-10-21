// import 'package:cyerbi/view/Utils/export_all.dart';
// class SignupController extends GetxController {
//   var fullNameController = TextEditingController();
//   var lastNameController = TextEditingController();
//   var dateController = TextEditingController();
//   var aboutController = TextEditingController();
//   var certificateController = TextEditingController();
//   var emailController = TextEditingController();
//   var phoneNumberController = TextEditingController();
//   var whatsAppNumberController = TextEditingController();
//   var passwordController = TextEditingController();
//   var dobController = TextEditingController();
//   var cityController = TextEditingController();
//   var zipCodeController = TextEditingController();
//   var existingpasswordController = TextEditingController();
//   var confirmPassController = TextEditingController();
//   var LocationController = TextEditingController();
//   var addressController = TextEditingController();
//   var intrestController = TextEditingController();
//   var trainingController = TextEditingController();
//   RxString errorMessageFirstName = "".obs;
//   RxString errorMessageLastName = "".obs;
//   RxString errorMessageAbout = "".obs;
//   RxString errorMessageintrest = "".obs;
//   RxString errorMessagetraining = "".obs;
//   RxString errorMessagecertificate = "".obs;
//   RxString errorMessageEmail = "".obs;
//   RxString errorMessagePhone = "".obs;
//   RxString errorMessageDob = "".obs;
//   RxString errorMessageCity = "".obs;
//   RxString errorMessageZipCode = "".obs;
//   RxString errorMessageDate = "".obs;
//   RxString errorMessageWhatsApp = "".obs;
//   RxString errorMessagePassword = "".obs;
//   RxString errorMessageConfirmPass = "".obs;
//   RxString errorExistingMessagePass = "".obs;
//   RxString errorMessageType = "".obs;
//   RxString errorMessageCountry = "".obs;
//   RxString errorMessageState = "".obs;
//   RxString errorMessageLocation = "".obs;
//   RxString errorMessageAddress = "".obs;
//   RxString errorMessageService = "".obs;
//   RxString errorMessageHowHear = "".obs;
//   RxString countryCodeFlag = "".obs;
//   RxString countryCodeValue = "Select".obs;
//   RxString countryCode = "".obs;
//   RxString statesDropdownvalue = 'Select'.obs;
//   List statesList = [
//     "Select",
//     "state 1",
//     "state 2",
//     "state 3",
//     "state 4",
//     "state 5"
//   ];
//   RxString typeDropdownvalue = 'Select'.obs;
//   List typeList = ["Select", "Company", "Individual"];
//   RxString servicesDropdownvalue = 'Select'.obs;
//   List servicesList = ["Select", "Auto Loan", "Auto Repair"];
//   RxString howHearDropdownvalue = 'Select'.obs;
//   List howHearList = [
//     "Select",
//     "Facebook",
//     "LinkedIn",
//     "WhatsApp",
//     "Google",
//     "Instagram",
//     "Other"
//   ];
//   RxBool obscureExistingPassword = true.obs;
//   RxBool obscurePassword = true.obs;
//   RxBool obscureConfirmPassword = true.obs;
//   RxBool agreeToPolicy = false.obs;
//   validateFirstName() {
//     final bool nameValid = RegExp(r'[!@#$%^&*(),.?":{}|<>]')
//         .hasMatch(fullNameController.text.trim());
//     if (fullNameController.text.trim().isEmpty) {
//       errorMessageFirstName.value = "Please Enter FullName";
//     } else if (nameValid) {
//       errorMessageFirstName.value = "Special Characters Are Not Allowed";
//     } else {
//       errorMessageFirstName.value = "";
//     }
//   }
//   validateEmail() {
//     final bool emailValid = RegExp(
//             r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
//         .hasMatch(emailController.text.trim());
//     if (emailController.text.trim().isEmpty) {
//       errorMessageEmail.value = "Please Enter E-Mail";
//     } else if (!emailValid) {
//       errorMessageEmail.value = "Enter valid email";
//     } else {
//       errorMessageEmail.value = "";
//     }
//   }
//   validateAbout() {
//     if (aboutController.text.trim().isEmpty) {
//       errorMessageAbout.value = "Please Enter About";
//     } else {
//       errorMessageAbout.value = "";
//     }
//   }
//   validateTraining() {
//     if (trainingController.text.trim().isEmpty) {
//       errorMessagetraining.value = "Please Enter Experience";
//     } else {
//       errorMessagetraining.value = "";
//     }
//   }
//   validateLastName() {
//     if (lastNameController.text.trim().isEmpty) {
//       errorMessageLastName.value = "Please Enter LastName";
//     } else {
//       errorMessageLastName.value = "";
//     }
//   }
//   validateDate() {
//     if (dateController.text.trim().isEmpty) {
//       errorMessageDate.value = "Please Enter Delivery Date";
//     } else {
//       errorMessageDate.value = "";
//     }
//   }
//   validateCity() {
//     if (cityController.text.trim().isEmpty) {
//       errorMessageCity.value = "Please Enter City";
//     } else {
//       errorMessageCity.value = "";
//     }
//   }
//   validateZipCode() {
//     if (zipCodeController.text.trim().isEmpty) {
//       errorMessageZipCode.value = "Please Enter ZipCode";
//     } else {
//       errorMessageZipCode.value = "";
//     }
//   }
//   validatePhoneNumber() {
//     if (phoneNumberController.text.trim().isEmpty) {
//       errorMessagePhone.value = "Please Enter Phone Number";
//     } else if (phoneNumberController.text.trim().length < 8 ||
//         phoneNumberController.text.trim().length > 10) {
//       errorMessagePhone.value = "Please Enter Correct Phone Number";
//     } else {
//       errorMessagePhone.value = "";
//     }
//   }
//   validateWhatsAppNumber() {
//     if (whatsAppNumberController.text.trim().isEmpty) {
//       errorMessageWhatsApp.value = "Please Enter WhatsApp Number";
//     } else {
//       errorMessageWhatsApp.value = "";
//     }
//   }
//   validateExistingPassword() {
//     if (existingpasswordController.text.trim().isEmpty) {
//       errorExistingMessagePass.value = "Please Enter Password";
//     } else if (existingpasswordController.text.trim().length < 8) {
//       errorExistingMessagePass.value =
//           "Password should be Minimum 8 Characters";
//     } else {
//       errorExistingMessagePass.value = "";
//     }
//   }
//   validatePassword() {
//     if (passwordController.text.trim().isEmpty) {
//       errorMessagePassword.value = "Please Enter Password";
//     } else if (passwordController.text.trim().length < 8) {
//       errorMessagePassword.value = "Password should be Minimum 8 Characters";
//     } else {
//       errorMessagePassword.value = "";
//     }
//   }
//   validateConfirmPassword() {
//     if (confirmPassController.text.trim().isEmpty) {
//       errorMessageConfirmPass.value = "Please Enter Password";
//     } else if (passwordController.text.trim() !=
//         confirmPassController.text.trim()) {
//       errorMessageConfirmPass.value = "Password didn't matched";
//     } else {
//       errorMessageConfirmPass.value = "";
//     }
//   }
//   validateType() {
//     if (typeDropdownvalue.value.isEmpty ||
//         typeDropdownvalue.value == "Select") {
//       errorMessageType.value = "Please Select Type";
//     } else {
//       errorMessageType.value = "";
//     }
//   }
//   validateCountry() {
//     if (countryCode.value.isEmpty || countryCode.value == "Select") {
//       errorMessageCountry.value = "Please Select Country";
//     } else {
//       errorMessageCountry.value = "";
//     }
//   }
//   validateState() {
//     if (statesDropdownvalue.value.isNotEmpty ||
//         statesDropdownvalue.value == "Select") {
//       errorMessageState.value = "Please Select State";
//     } else {
//       errorMessageState.value = "";
//     }
//   }
//   validateService() {
//     if (servicesDropdownvalue.value.isNotEmpty ||
//         servicesDropdownvalue.value == "Select") {
//       errorMessageService.value = "Please Select Service";
//     } else {
//       errorMessageService.value = "";
//     }
//   }
//   validateHowHear() {
//     if (howHearDropdownvalue.value.isNotEmpty ||
//         howHearDropdownvalue.value == "Select") {
//       errorMessageHowHear.value = "Please Select How You Hear About Us";
//     } else {
//       errorMessageHowHear.value = "";
//     }
//   }
//   validateCertificate() {
//     if (certificateController.text.trim().isEmpty) {
//       errorMessagecertificate.value = "Please Enter Certificate";
//     } else {
//       errorMessagecertificate.value = "";
//     }
//   }
//   validateLocation() {
//     if (LocationController.text.trim().isEmpty) {
//       errorMessageLocation.value = "Please Enter Location";
//     } else {
//       errorMessageLocation.value = "";
//     }
//   }
//   validateAddress() {
//     if (addressController.text.trim().isEmpty) {
//       errorMessageAddress.value = "Please Enter Adress";
//     } else {
//       errorMessageAddress.value = "";
//     }
//   }
//   signUp(context, data) {
//     validateFirstName();
//     validateEmail();
//     validatePassword();
//     validateConfirmPassword();
//     if (errorMessageFirstName.value == "" &&
//         errorMessageEmail.value == "" &&
//         errorMessagePassword.value == "" &&
//         errorMessageConfirmPass.value == "") {
//       // apiServices().Register(context, data);
//     } else {
//       Get.snackbar(
//         AppStrings.error,
//         AppStrings.allFieldsRequired,
//         // backgroundColor: Colors.black.withOpacity(0.5)
//       );
//     }
//   }
//   ChangePassword(context, data) {
//     validateExistingPassword();
//     validatePassword();
//     validateConfirmPassword();
//     if (errorMessagePassword.value == "" &&
//         errorMessageConfirmPass.value == "" &&
//         errorExistingMessagePass.value == "") {
//       // apiServices().ChangePassword(context, data);
//     } else {
//       Get.snackbar(
//         AppStrings.error,
//         AppStrings.allFieldsRequired,
//         // backgroundColor: Colors.black.withOpacity(0.5)
//       );
//     }
//   }
//   ChangeResetPassword(context, data) {
//     validatePassword();
//     validateConfirmPassword();
//     if (errorMessagePassword.value == "" &&
//         errorMessageConfirmPass.value == "") {
//       // Get.to(const SignIn());
//       // apiServices().ResetPassword(context, data);
//     } else {
//       Get.snackbar(
//         AppStrings.error,
//         AppStrings.allFieldsRequired,
//         // backgroundColor: Colors.black.withOpacity(0.5)
//       );
//     }
//   }
//   CreateProfile(context, data, file) {
//     validateFirstName();
//     // validateEmail();
//     validatePhoneNumber();
//     validateLocation();
//     if (errorMessageFirstName.value == "" &&
//         errorMessageEmail.value == "" &&
//         errorMessagePhone.value == "" &&
//         errorMessageLocation.value == "") {
//       // Get.to(() => SMBottomAppbar());
//       // apiServices().CreateProfile(context, data, file);
//     } else {
//       Get.snackbar(
//         AppStrings.error,
//         AppStrings.allFieldsRequired,
//         // backgroundColor: Colors.black.withOpacity(0.5)
//       );
//     }
//   }
//   EditProfile(context, data, file) {
//     validateFirstName();
//     validateEmail();
//     validatePhoneNumber();
//     validateLocation();
//     if (errorMessageFirstName.value == "" &&
//         errorMessageEmail.value == "" &&
//         errorMessagePhone.value == "" &&
//         errorMessageLocation.value == "") {
//       // Get.to(() => SMBottomAppbar());
//       // apiServices().EditProfile(context, data, file);
//     } else {
//       Get.snackbar(
//         AppStrings.error,
//         AppStrings.allFieldsRequired,
//         // backgroundColor: Colors.black.withOpacity(0.5)
//       );
//     }
//   }
// }