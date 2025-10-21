import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_bg_container_widget.dart';

class ProfileContainerWidget extends StatelessWidget {
  final String title;
  final IconData leadingIcon;
  final IconData? trailingIcon;
  final Color? color;
  final Color? iconColor;
  final Color? titleColor;

  const ProfileContainerWidget({
    super.key,
    required this.title,
    required this.leadingIcon,
    this.trailingIcon,
    this.color,
    this.iconColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBgContainerWidget(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(leadingIcon, color: iconColor ?? Color(0xff5A6684)),
              S.h30,
              Text(
                title,
                style: context.labelMedium.copyWith(
                  fontWeight: FontWeight.w400,
                  color: titleColor ?? Colors.black,
                ),
              ),
            ],
          ),
          Icon(trailingIcon, color: iconColor ?? Color(0xff5A6684)),
        ],
      ),
    );
  }
}
