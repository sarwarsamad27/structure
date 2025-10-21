// ignore_for_file: non_constant_identifier_names, use_super_parameters


import 'package:lucide_icons/lucide_icons.dart';
import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/custom_app_container_widget.dart';

class LeaderboardItem extends StatelessWidget {
  final String rank;
  final String name;
  final int xp;
  final Color color;
   final Gradient? Containercolor;
   final Color? ContainerBordercolor;
   final Color? FirstContainerBordercolor ;

  const LeaderboardItem({
    Key? key,
    required this.rank,
    required this.name,
    required this.xp,
    this.Containercolor,
    this.ContainerBordercolor,
    this.FirstContainerBordercolor,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomAppContainer(
     
    Containercolor: Containercolor,
      child:
       Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border:   Border.all(color: FirstContainerBordercolor ??Colors.transparent)
                ),
                child: Center(
                  child: (rank == 'Gold' || rank == 'Silver' || rank == 'Bronze')
                      ?  Icon(
                          LucideIcons.crown,
                          color: context.primaryContainer,
                          
                        )
                      : Text(
                          rank,
                          style:  context.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: context.onSecondary,
                          ),
                          
                          
                          
                           
                        ),
                ),
              ),
              S.h15,
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.primary,width: 2.w),
                ),
                child:  Icon(
                  Icons.person,
                  color: context.primary,
                  size: 28,
                ),
              ),
              S.h10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: context.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.secondary,
                      fontSize: 18.h
                    ),
                    
                    
                
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                         TextSpan(
                          text: '★ ',
                          style: context.bodySmall.copyWith(
                            color: AppColor.orangeContainer,
                        ),
                         ),
                        TextSpan(
                          text: '$xp XP',
                          style: context.bodySmall.copyWith(
                            color: context.onSecondary  
                        ),
                        )
                      ],
                    ),
                  ),
                  
                ],
              ),
            ],
          ),
         

CustomButton(onTap: (){},

gradient: context.gradientTheme.primaryGradient,
        border: Border.all(color:  Colors.transparent),  
          isGradient: false,
         height: 40.h,
          width: 70.w,
          child: Text(
              '$xp',
              
            ),
)




          // Container(
          //   padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          //   decoration: BoxDecoration(
          //     color: const Color(0xFF4BB17B),
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: Text(
          //     '$xp',
          //     style: const TextStyle(
          //       fontSize: 18,
          //       color: Colors.white,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          // )
        ],
      ),
    );
  }
}
