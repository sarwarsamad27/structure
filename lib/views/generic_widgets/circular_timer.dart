
//   import 'package:circular_countdown_timer/circular_countdown_timer.dart';

// import '../../utils/basic_exports.dart';

// Widget circularCountDownTimerWidget(CountDownController countDownController ) {
//     return Align(
//       alignment: Alignment.center,
//       child: Container(
//         decoration: const BoxDecoration(
//           color: Colors.transparent,
//           shape: BoxShape.circle,
//         ),
//         child: CircularCountDownTimer(
//           duration: 60,
//           initialDuration: 0,
//           width: 0.28.sw,
//           height: 0.2.sh,
//           strokeWidth: 6,
//           ringColor: Colors.transparent,
//           fillColor: AppColor.white,
//           backgroundColor: const Color(0xff5B5A67).withOpacity(0.8),
//           strokeCap: StrokeCap.round,
//           textStyle: TextStyle(
//             fontSize: 18.0.sp,
//             color: AppColor.white,
//           ),
//           textFormat: CountdownTextFormat.MM_SS,
//           isReverse: true,
//           isReverseAnimation: true,
//           isTimerTextShown: true,
//           autoStart: true,
//           controller: countDownController,
//           onStart: () {
//             debugPrint('Countdown Started');
//           },
//           onComplete: () {
//             debugPrint('Countdown Ended');
//           },
//         ),
//       ),
//     );
//   }