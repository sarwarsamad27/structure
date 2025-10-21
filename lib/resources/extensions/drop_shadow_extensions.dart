
import 'package:structure/utils/basic_exports.dart';

extension CustomShadows on BoxShadow {
  static List<BoxShadow> get defaultShadow => [
    BoxShadow(
      color: Colors.grey.withOpacity(0.3),
      blurRadius: 18.r,
      offset: Offset(0, 12),
      spreadRadius: 0,
    ),
  ];
  static List<BoxShadow> get containerShadow => [
    BoxShadow(
      color: Colors.grey.withOpacity(0.2),
      blurRadius: 10.r,
      offset: Offset(0, 3),
      spreadRadius: 0,
    ),
  ];
}
