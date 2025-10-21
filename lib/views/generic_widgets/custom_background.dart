import 'package:structure/utils/basic_exports.dart';

class AppBackground extends StatelessWidget {
  final Widget? child;
  final bool isImageInBackground;
  const AppBackground({super.key, this.child, this.isImageInBackground = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: context.gradientTheme.primaryGradient,
        image: isImageInBackground
            ? DecorationImage(
                image: AssetImage(AppAssets.images.appBackground),
                fit: BoxFit.fill,
              )
            : null,
      ),
      child: child,
    );
  }
}
