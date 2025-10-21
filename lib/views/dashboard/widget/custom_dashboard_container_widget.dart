import 'package:structure/utils/basic_exports.dart';

class CustomDashboardContainerWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subTitle;

  const CustomDashboardContainerWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      width: 185.w,
      decoration: BoxDecoration(
        color: context.primaryContainer,
        border: Border.all(color: context.outline,),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: context.shadow,
            blurRadius: 4,
            spreadRadius: 1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
              child: SvgPicture.asset(
                height: 12.h,
                width: double.infinity,
                imagePath,
                fit: BoxFit.fill, 
                color: context.primary,
              ),
            ),
          ),

          // Text section
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: context.bodyMedium.copyWith(
                    color: context.secondary,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                  ),
                ),
                S.v5,
                Text(
                  subTitle,
                  style: context.bodySmall.copyWith(
                    color: context.primary,
                    fontWeight: FontWeight.w400,
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ).paddingSymmetric(horizontal: 12.w)
          ),
      
        ],
      )
    ); 
      
      
      
    
  }
}
