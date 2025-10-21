import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_app_container_widget.dart';
import 'package:structure/views/generic_widgets/custom_progress_bar.dart';

class LessonProgressCard extends StatelessWidget {
  final int lessonNumber;
  final String title;
  final String subtitle;
  final String arabicText;
  final String? hurf;

  final double progress;
  const LessonProgressCard({
    super.key,
    required this.lessonNumber,
    required this.title,
    this.hurf,
    required this.subtitle,
    required this.arabicText,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomAppContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 45.w,
                    width: 45.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.circleContainer
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      lessonNumber.toString().padLeft(2, '0'),
                      style: context.bodySmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.secondary
                      ),
                    ),
                  ),
                  S.h10,

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            title,
                            style: context.titleMedium.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.secondary
                            ),
                          ),
                          S.h5,
                          Text(hurf ?? "", style: context.bodyMedium.copyWith(
                            color: context.primary
                          ),),
                        ],
                      ),
                      S.v5,
                      Text(subtitle, style: context.bodySmall.copyWith(color: context.onSecondary)),
                    ],
                  ),
                ],
              ),

              Text(
                arabicText,
                style: context.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.sp,
                  color: context.primary
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: CustomProgressBar(
                  value: progress,
                ).paddingOnly(left: 55.w),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "${(progress * 100).toInt()}%",
              style: context.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
