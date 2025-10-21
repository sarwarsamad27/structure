import 'package:structure/utils/basic_exports.dart';

class CircleContainerWidget extends StatelessWidget {
  final String text;
  final String subtext;
  final Color color;
  const CircleContainerWidget({
    super.key,
    required this.text,
    required this.subtext,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(2.sp),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.black,
            ),
          ),
          child: Container(
            height: 35.h,
            width: 35.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
            child: Center(
              child: Text(
                text,
                style: context.titleMedium.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
        5.verticalSpace,
        Text(
          subtext,
          style: context.titleMedium.copyWith(
              color: Colors.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
