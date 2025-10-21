import 'dart:ui';

import 'package:structure/utils/basic_exports.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';

import 'package:intl_phone_field/intl_phone_field.dart';

class PhoneTextFormFieldWidget extends StatelessWidget {
  final TextEditingController? phonecontroller;
  final bool flagIndicator;
  final bool showLengthCheck;
  final Color? borderColor;
  final Color lengthCheckColor;
  final Color? bgcolor;
  final double? height;
  final double? radius;
  final Color bgColor;
  final Color iconColor;
  final Color textColor;
  const PhoneTextFormFieldWidget({
    this.phonecontroller,
    required this.flagIndicator,
    super.key,
    required this.showLengthCheck,
    required this.lengthCheckColor,
    required this.bgColor,
    required this.textColor,
    this.borderColor,
    this.bgcolor,
    this.radius,
    required this.iconColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 58.h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: bgcolor ?? Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(radius ?? 12.r),
            ),
            child: IntlPhoneField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              showCountryFlag: flagIndicator,
              controller: phonecontroller,
              dropdownIconPosition: IconPosition.trailing,
              initialCountryCode: 'US',
              autofocus: false,
              dropdownIcon: Icon(
                Icons.keyboard_arrow_down,
                color: iconColor,
                size: 20.sp,
              ),
              dropdownTextStyle: context.bodySmall.copyWith(
                color: textColor,
              ),
              pickerDialogStyle: PickerDialogStyle(
                backgroundColor: Colors.white,
                countryNameStyle: context.bodySmall.copyWith(
                  color: Colors.black,
                ),
                countryCodeStyle: context.bodySmall.copyWith(
                  color: Colors.black,
                ),
                searchFieldInputDecoration: InputDecoration(
                  hintText: 'Search',
                  iconColor: Colors.black,
                  hintStyle: context.bodySmall.copyWith(
                    color: Colors.black,
                  ),
                  focusedBorder: const OutlineInputBorder(),
                  enabledBorder: const OutlineInputBorder(),
                  border: const OutlineInputBorder(),
                  suffixIcon: const Icon(
                    Icons.search,
                    color: Colors.black,
                  ),
                ),
              ),
              flagsButtonMargin: const EdgeInsets.symmetric(horizontal: 10),
              disableLengthCheck: !showLengthCheck,
              dropdownDecoration: BoxDecoration(
                color: Colors.transparent,
                border: BorderDirectional(
                  end:
                      BorderSide(color: borderColor ?? const Color(0xffDBE2EC)),
                ),
              ),
              style: context.bodySmall.copyWith(
                color: textColor ?? Colors.black,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(10),
                filled: true,
                fillColor: bgColor,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: borderColor ?? Colors.grey,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: borderColor ?? Colors.grey,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(
                    color: Colors.red,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(
                    color: Colors.red,
                  ),
                ),
                counterStyle: TextStyle(color: lengthCheckColor),
                hintText: '1234567890',
                hintStyle: context.bodySmall.copyWith(
                  color: textColor,
                ),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              languageCode: "en",
              onChanged: (phone) {},
              onCountryChanged: (country) {
                country.name.print();
              },
            ),
          ),
        ),
      ),
    );
  }
}
