// import 'package:the_alaska_plan/utils/basic_exports.dart';

// Widget WeatherUpdatedWidget(BuildContext context) {
//   return Column(
//     children: [
//       10.verticalSpace,
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             "Weather Updates",
//             style: context.titleMedium.copyWith(
//                 color: context.onPrimary, fontWeight: FontWeight.w600),
//             textAlign: TextAlign.start,
//           ),
//           Text(
//             "May 18.2024",
//             style: context.titleMedium.copyWith(
//                 color: context.onPrimary, fontWeight: FontWeight.w500),
//             textAlign: TextAlign.start,
//           ),
//         ],
//       ),
//       10.verticalSpace,
//       SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: List.generate(
//               6,
//               (i) => Container(
//                 margin: const EdgeInsets.only(right: 10),
//                 padding: const EdgeInsets.all(12),
//                 width: 70.w,
//                 height: 140.h,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12.r),
//                     border: Border.all(
//                       color: Colors.grey.withOpacity(0.7),
//                     ),
//                     color: i == 0
//                         ? const Color(0xff786643).withOpacity(0.9)
//                         : Colors.white),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       i == 0 ? "1 PM" : "${1 + i} PM",
//                       style: context.titleSmall.copyWith(
//                           fontSize: 12.sp,
//                           color: i == 0 ? Colors.white : Colors.blue,
//                           fontWeight: FontWeight.w500),
//                       textAlign: TextAlign.start,
//                     ),
//                     i == 0
//                         ? const Icon(
//                             Icons.wb_sunny,
//                             color: Colors.amber,
//                           )
//                         : i == 1
//                             ? const Icon(
//                                 Icons.cloud,
//                                 color: Color(0xffB7C4D1),
//                               )
//                             : i == 2
//                                 ? const Icon(
//                                     Icons.cloudy_snowing,
//                                     color: Color(0xffB7C4D1),
//                                   )
//                                 : const Icon(
//                                     Icons.wb_sunny,
//                                     color: Colors.amber,
//                                   ),
//                     Text(
//                       i == 0 ? "27°" : "${27 - i}",
//                       style: context.titleLarge.copyWith(
//                           color: i == 0 ? Colors.white : Colors.blue,
//                           fontWeight: FontWeight.w500),
//                       textAlign: TextAlign.start,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ))
//     ],
//   );
// }
