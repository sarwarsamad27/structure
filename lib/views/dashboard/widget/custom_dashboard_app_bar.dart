import 'package:structure/utils/basic_exports.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget? child;
  final bool isImageInBackground;
  final double height;
  final double? containerHeight;
  final BorderRadius? borderRadius;
  final double? containerWidth;
  final bool isImageBigger;

  const CustomAppBarWidget({
    super.key,
    this.child,
    this.isImageInBackground = true,
    required this.height,
    this.containerHeight,
    this.containerWidth,
    this.borderRadius,
    this.isImageBigger = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: containerHeight,
      width: containerWidth,
      decoration: BoxDecoration(
        borderRadius:
            borderRadius ??
            BorderRadius.only(
              bottomLeft: Radius.circular(22.r),
              bottomRight: Radius.circular(22.r),
            ),
        image: isImageInBackground
            ? DecorationImage(
                image: AssetImage(
                  isImageBigger
                      ? AppAssets.images.appbarBackgroungImage
                      : AppAssets.images.smallBackgroundImage,
                ),
                fit: BoxFit.cover,
              )
            : null,
        gradient: context.gradientTheme.primaryGradient,
      ),
      child: child,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
