import 'package:structure/utils/basic_exports.dart';

class CustomAppbarContainerWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final double? height;
  final double? width;

  const CustomAppbarContainerWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 120.h,
      width: width ?? 160.w,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFFFFFFF)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(icon, height: 27.h, width: 27.w),
              SizedBox(width: 15.w),
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.displayLarge?.copyWith(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          Text(
            subtitle,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ).paddingSymmetric(horizontal: 20.w, vertical: 15.h),
    );
  }
}
