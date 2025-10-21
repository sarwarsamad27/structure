import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/dropdown_widget.dart';
import 'package:structure/views/leaderBoard/learnQaida_view.dart';
import 'package:structure/views/leaderBoard/widgets/leader_board_item_container.dart';

class LeaderBoardView extends StatelessWidget {
  const LeaderBoardView({super.key});

  @override
  Widget build(BuildContext context) {
    final leaderboard = [
      {
        'name': 'Fatima',
        'rank': 'Gold',
        'xp': 1250,
        'color': const Color(0xFFFFC107),
      },
      {
        'name': 'Ahmed',
        'rank': 'Silver',
        'xp': 9250,
        'color': const Color(0xFFBDBDBD),
      },
      {
        'name': 'Aisha Khan',
        'rank': 'Bronze',
        'xp': 1250,
        'color': const Color(0xFFB87333),
      },
      {
        'name': 'Omar Ali',
        'rank': '4',
        'xp': 980,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Maryam',
        'rank': '5',
        'xp': 920,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Yusuf Malik',
        'rank': '6',
        'xp': 850,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Zainab Farooq',
        'rank': '7',
        'xp': 780,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Bilal Rahman',
        'rank': '8',
        'xp': 720,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Hafsa',
        'rank': '9',
        'xp': 680,
        'color': const Color(0xFFE3F2FD),
      },
      {
        'name': 'Ibrahim Said',
        'rank': '10',
        'xp': 650,
        'color': const Color(0xFFE3F2FD),
      },
    ];

    return Scaffold(

      body: Column(
        children: [
          CustomAppBar(
            title: 'Leaderboard',
            subtitle: 'Compete with fellow learners',
            showPremium: true,
            onBack: () {
             Navigator.pop(context);
            },
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text(
                      'Score List',

                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.h,
                        color: context.secondary
                      ),
                    
                      
                      
                     
                    ),
                    CustomButton(
                      height: 50.h,
                      width: 50.w,
                      padding: EdgeInsets.all(6.w),
                      border: Border.all(color: context.outline),
                      color: context.primaryContainer,
                      isGradient: false,
                      onTap: () {},
                      onTapDown: (TapDownDetails details) {
                        final RenderBox overlay =
                            Overlay.of(context).context.findRenderObject()
                                as RenderBox;

                        final RelativeRect position = RelativeRect.fromLTRB(
                          details.globalPosition.dx,
                          details.globalPosition.dy,
                          overlay.size.width - details.globalPosition.dx,
                          0,
                        );

                        showMenu<String>(
                          context: context,
                          elevation: 0,
                          surfaceTintColor: Colors.transparent,
                          color: Colors.transparent,
                          position: position,
                          items: [
                            PopupMenuItem(
                              enabled: false,
                              padding: EdgeInsets.zero,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  
                                  Positioned(
                                    top: -6,
                                    right: 20,
                                    child: CustomPaint(
                                      size: const Size(14, 7),
                                      painter: TrianglePainter(
                                        color: context.primaryContainer,
                                      ),
                                    ),
                                  ),

                                
                                  Container(
                                    decoration: BoxDecoration(
                                      color: context.primaryContainer,
                                      borderRadius: BorderRadius.circular(10.r),
                                      border: Border.all(
                                        color: context.outline,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        buildMenuItem('Daily'),
                                        buildDivider(),
                                        buildMenuItem('Weekly'),
                                        buildDivider(),
                                        buildMenuItem('Monthly'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ).then((value) {
                          if (value != null) {
                            debugPrint('Selected: $value');
                          }
                        });
                      },
                      child: SvgPicture.asset('assets/icons/filter_icon.svg'),
                    ),
                  ],
                ),
                S.v10,

                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemCount: leaderboard.length,
                    itemBuilder: (context, index) {
                      final item = leaderboard[index];

                      return LeaderboardItem(
                        rank: item['rank'].toString(),
                        name: item['name'].toString(),
                        xp: item['xp'] is int
                            ? item['xp'] as int
                            : int.parse(item['xp'].toString()),
                        color: item['color'] as Color,
                      );
                    },
                  ),
                ),
                 S.v10,
                const Text(
                  'Your Rank',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
                S.v10,

                LeaderboardItem(
                  ContainerBordercolor: context.outline,
                  Containercolor: context.gradientTheme.primaryGradient
                      .withOpacity(0.5),
                  FirstContainerBordercolor: context.primary,
                  rank: 'Y',
                  name: 'You',
                  xp: 420,
                  color: const Color(0xFFE3F2FD),
                ),
              ],
            ).paddingSymmetric(horizontal: 16, vertical: 10),
          ),

          //           LeaderboardItem(
          //   rank: 'Gold',
          //   name: 'Fatima',
          //   xp: 1250,
          //   color: Colors.amber,

          // ),
          // LessonProgressCard(
          //   hurf: "sd",
          //   lessonNumber: 1,
          //   title: 'Alphabets',
          //   subtitle: 'Single lesson',
          //   arabicText: 'اب',
          //   progress: 0.25,
          // ),
          // XPProgressBar(
          //   currentXP: 400,
          //   totalXP: 1000,
          //   currentLevel: 3,
          //   nextLevel: 4,
          // )
        ],
      ),
    );
  }
}
