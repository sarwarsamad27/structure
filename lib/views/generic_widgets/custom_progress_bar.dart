
import 'package:structure/utils/basic_exports.dart';

class CustomProgressBar extends StatelessWidget {
  final double value; 
  final double? height;

  const CustomProgressBar({
    super.key,
    required this.value,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final barHeight = height ?? 6.h;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        height: barHeight,
        width: double.infinity,
        color: AppColor.indicatorBackgroundColor,
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: value.clamp(0.0, 1.0) * MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: context.primary,
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
