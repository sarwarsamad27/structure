import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:structure/resources/extensions/context_extension.dart';
import 'package:structure/resources/theme/color_scheme.dart';
import 'package:structure/utils/sized_boxes.dart';
import 'package:structure/views/generic_widgets/custom_progress_bar.dart';

class XPProgressBar extends StatelessWidget {
  final String rank;
  final int currentXP;
  final int totalXP;

  const XPProgressBar({
    super.key,
    required this.rank,
    required this.currentXP,
    required this.totalXP,
  });

  @override
  Widget build(BuildContext context) {
    double progress = currentXP / totalXP;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
       color: context.onPrimary,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.outline,
        ),
        boxShadow: [
          BoxShadow(
            color: context.shadow.withOpacity(0.7),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 55.h,
            width: 55.h,
            decoration:  BoxDecoration(
              gradient: AppColor.yellowGradient,
              shape: BoxShape.circle,
            ),
            child:  Icon(
                    LucideIcons.crown,
                    size: 20.sp,
                    color: context.onPrimary,
                  ),
          ),
         
          S.h10,

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Rank: $rank",
                      style: context. bodySmall.copyWith(
                        color: context.secondary
                      )
                      // TextStyle(
                      //   fontWeight: FontWeight.w600,
                      //   fontSize: 13.sp,
                      //   color: Colors.black87,
                      // ),
                    ),
                    Text(
                      "$currentXP/$totalXP",
                      style: context.bodySmall.copyWith(
                        color: context.secondary
                      )
                     
                    ),
                  ],
                ),

                S.v5,

                // Progress bar
               CustomProgressBar(
                height: 10.h,
                  value: progress,
                ),

                SizedBox(height: 6.h),

                // XP text
                Text(
                  "XP ${currentXP}+",
                  style: context.bodySmall.copyWith(
                    color: context.secondary
                  ),
                  
                
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
