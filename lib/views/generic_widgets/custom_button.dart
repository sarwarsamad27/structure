import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:structure/resources/extensions/context_extension.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final Color? fontcolor;
  final Color? color;
  final double? fontsize;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final Border? border;
  final EdgeInsetsGeometry? padding;
  final FontWeight? fontWeight;
  final Widget? child;
  final LinearGradient? gradient;
  final List<BoxShadow>? boxShadow;
  final bool isGradient;
  final VoidCallback onTap;
  final Function(TapDownDetails)? onTapDown;

  const CustomButton({
    super.key,
    this.isGradient = true,
    this.text,
    this.fontcolor = Colors.white,
    this.color,
    this.fontsize = 16,
    this.height = 50,
    this.width = 390,
    this.padding,
    this.fontWeight = FontWeight.w400,
    this.boxShadow,
    this.child,
    this.borderRadius,
    this.border,
    this.gradient,
    required this.onTap,
    this.onTapDown,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onTapDown: onTapDown,
      child: Container(
        alignment: Alignment.center,
        height: (height ?? 52).h,
        width: (width ?? 390).w,
         decoration: BoxDecoration(
        color: (color != null && isGradient == false) ? color : null,
        gradient: (color == null || isGradient == true)
            ? gradient
            ?? context.gradientTheme.buttonGradient
            : null,
        boxShadow:
            boxShadow ??
            [
              const BoxShadow(
                blurRadius: 30,
                offset: Offset(0, 16),
                color: Color(0xff0000171F),
              ),
            ],
        borderRadius: borderRadius ?? BorderRadius.circular(10.r),
        border: border ??Border.all(color: context.onPrimary),
      
      ),
        padding: padding ?? EdgeInsets.symmetric(horizontal: 10.w),
        child: child ??
            Center(
              child: text != null
                  ? Text(
                      text!,
                      style: TextStyle(
                        fontSize: (fontsize ?? 16).sp,
                        color: fontcolor,
                        fontWeight: fontWeight,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
      ),
    );
  }
}
