import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:structure/utils/basic_exports.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final double? width;
  final double? height;
  final double? customPadding;
  final bool? icon;
  final void Function(PointerDownEvent)? onTapOutside;
  final String? keyValue;
  final String? hintText;
  final double? hintTextSize;
  final int? minLines;
  final String? initialValue;
  final String? headerText;
  final double? inputTextSize;
  final InputBorder? errorBorder;
  final FontWeight? fontWeight;
  final Widget? suffixIcon;
  final String? Function(String?)? validate;
  final Function(String)? onChange;
  final Function(String)? onFieldSubmitted;
  final bool obsecureText;
  final bool border;
  final bool shadow;
  final bool authShadow;
  final bool devider;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? maxLength;
  final Color? color;
  final Color? bgcolor;
  final List<TextInputFormatter>? inputFormatters;
  final bool readonly;
  final Function()? ontap;
  final double? radius;
  final TextInputType? fieldInputType;
  final Color? iconColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? headerTextColor, cursorColor;
  final EdgeInsets? PrefixPadding;

  const AppTextField({
    Key? key,
    this.controller,
    this.prefixIcon,
    this.customPadding,
    this.icon = true,
    this.width,
    this.height,
    this.keyValue = "1",
    this.hintText,
    this.hintTextSize,
    this.initialValue,
    this.headerText,
    this.inputTextSize,
    this.fontWeight,
    this.suffixIcon,
    this.validate,
    this.onChange,
    this.onFieldSubmitted,
    this.obsecureText = false,
    this.border = true,
    this.shadow = false,
    this.authShadow = false,
    this.devider = true,
    this.keyboardType,
    this.maxLines = 1,
    this.color,
    this.inputFormatters,
    this.readonly = false,
    this.ontap,
    this.radius,
    this.fieldInputType,
    this.iconColor,
    this.bgcolor,
    this.hintColor,
    this.headerTextColor,
    this.borderColor,
    this.PrefixPadding,
    this.errorBorder,
    this.maxLength,
    this.onTapOutside,
    this.cursorColor,
    this.minLines,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: validate,
      builder: (formState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (headerText != null)
              Padding(
                padding: EdgeInsets.only(
                  left: customPadding ?? 0,
                  bottom: 10.h,
                ),
                child: Text(
                  headerText!,
                  style: context.titleMedium.copyWith(
                    color: headerTextColor ?? Colors.white,
                    fontWeight: fontWeight ?? FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            if (headerText != null) 5.verticalSpace,
            ClipRRect(
              borderRadius: BorderRadius.circular(radius ?? 10.r),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: width ?? 390.w,
                  height: height ?? 52.h,
                  decoration: BoxDecoration(
                    color: bgcolor ?? Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(radius ?? 10.r),
                    border: Border.all(
                      color: borderColor ?? Colors.white,
                      width: 1.0,
                    ),
                    boxShadow: shadow
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ]
                        : [],
                  ),
                  child: TextFormField(
                    minLines: minLines,
                    controller: controller,

                    onTapOutside:
                        onTapOutside ??
                        (PointerDownEvent event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                    initialValue: initialValue,
                    autofocus: false,
                    onTap: ontap,
                    readOnly: readonly,
                    keyboardType: keyboardType ?? TextInputType.text,
                    onChanged: (val) {
                      formState.didChange(val);
                      onChange?.call(val);
                    },
                    inputFormatters: inputFormatters,
                    style: TextStyle(
                      fontSize: inputTextSize ?? 16.sp,
                      fontWeight: fontWeight ?? FontWeight.w300,
                      color: color ?? Colors.white,
                    ),
                    cursorColor: cursorColor ?? context.primary,
                    obscureText: obsecureText,
                    maxLines: maxLines,
                    maxLength: maxLength,
                    onFieldSubmitted: onFieldSubmitted,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 15.h,
                        horizontal: 20.0.w,
                      ),
                      hintText: hintText,
                      fillColor: Colors.transparent,
                      filled: true,
                      prefixIcon: prefixIcon != null
                          ? Padding(
                              padding:
                                  PrefixPadding ??
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: prefixIcon,
                            )
                          : null,
                      suffixIcon: suffixIcon,
                      hintStyle: TextStyle(
                        fontSize: hintTextSize ?? 14.sp,
                        fontWeight: FontWeight.w400,
                        color: hintColor ?? Colors.white,
                      ),
                      border: InputBorder.none,
                      errorBorder: errorBorder,
                    ),
                  ),
                ),
              ),
            ),
            if (formState.hasError)
              Padding(
                padding: EdgeInsets.only(left: 12.w, top: 5.h),
                child: Text(
                  formState.errorText ?? '',
                  style: TextStyle(color: Colors.red, fontSize: 12.sp),
                ),
              ),
          ],
        );
      },
    );
  }
}
