// ignore_for_file: non_constant_identifier_names, use_super_parameters

import 'package:structure/utils/basic_exports.dart';

class CustomAppContainer extends StatelessWidget {
  final Color? color;
  final Gradient? Containercolor;
  final Color? ContainerBordercolor;
  final Color? FirstContainerBordercolor;
  final Widget? child;
  final height;
  final width;

  const CustomAppContainer({
    Key? key,

    this.Containercolor,
    this.ContainerBordercolor,
    this.FirstContainerBordercolor,
    this.color,
    this.child,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ,
      width: width,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        gradient:
            Containercolor ??
             
               AppColor.containerGradient,
             
           
        border: Border.all(color: ContainerBordercolor ?? Color(0xffD9E5FF)),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: context.shadow,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
        
    );
  }
}
