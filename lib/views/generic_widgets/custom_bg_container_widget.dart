import 'package:structure/utils/basic_exports.dart';

class CustomBgContainerWidget extends StatelessWidget {
  final Widget child;
  final Color? color;
  const CustomBgContainerWidget({super.key, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        border: Border.all(color: const Color(0xFFD6DBE6)),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9E9E9E).withOpacity(0.3),
            blurRadius: 0.1,
            spreadRadius: 0.1,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: child,
    );
  }
}
