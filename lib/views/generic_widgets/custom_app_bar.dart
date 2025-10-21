import 'package:lucide_icons/lucide_icons.dart';
import 'package:structure/utils/basic_exports.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showPremium; 
  final VoidCallback? onBack;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.subtitle,
    this.showPremium = false,
    this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 80.h,
        left: 20.w,
        right: 20.w,
        bottom: 16.h,
      ),
      decoration: BoxDecoration(
        gradient: 
           context.gradientTheme.primaryGradient,
         
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(10.r),
          bottomRight: Radius.circular(10.r),
        ),
      ),
      child: Row(
        children: [
       
          CustomButton(
            height: 40.h,
            width: 40.w,
            color: context.primaryContainer,
            border: Border.all(color: context.outline),
            isGradient: false,
            onTap: onBack ?? () => Navigator.pop(context),
            child: Center(
              child: Icon(
                Icons.arrow_back_ios,
                size: 15.sp,
                color: context.primary,
              ).paddingOnly(left: 3.w)
                  
            ),
          ),

          SizedBox(width: 12.w),

         
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    style: context.titleLarge,
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: EdgeInsets.only(top: 3.h),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        subtitle!,
                        style: context.bodyMedium,
                      ),
                    ),
                  ),
              ],
            ),
          ),

        
          if (showPremium)
            Container(
              margin: EdgeInsets.only(left: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColor.orangeScheme.primary,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.crown,
                    size: 16.sp,
                    color: AppColor.orangeScheme.onSecondary,
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    'Premium',
                    style: context.bodyMedium,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
