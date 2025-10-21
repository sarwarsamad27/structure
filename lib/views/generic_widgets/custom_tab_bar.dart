import 'package:structure/utils/basic_exports.dart';

class CustomTabBar {
  static Widget tabBar(
    BuildContext context, {
    required List<String> options,
    required int currentIndex,
    required Function(int) onChanged,
  }) {
    return Container(
      height: 52,
      child: Row(
        children: List.generate(
          options.length,
          (i) => tab(
            context,
            label: options[i],
            onTap: () => onChanged(i),
            isSelected: currentIndex == i,
          ),
        ),
      ),
    );
  }

  static Widget tab(
    BuildContext context, {
    required String label,
    VoidCallback? onTap,
    required bool isSelected,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                  color: context.primary),
            ),
            4.verticalSpace,
            Container(
              height: 2.h,
              width: 160.w,
              color: isSelected ? context.primary : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
