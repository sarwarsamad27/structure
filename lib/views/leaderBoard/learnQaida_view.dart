import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/leaderBoard/widgets/custom_lesson_progress_container.dart';

class LearnQaidaScreen extends StatelessWidget {
  const LearnQaidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
      final leaderboard = [
      {
        'lessonNumber': 1,  
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ا',
        'progress': 0.25,
        'hurf': '(Hurf-e-Tahaji)',
      },
      {
      'lessonNumber': 2,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ب',
        'progress': 0.35,
        'hurf': '',
     
      },
      {
        'lessonNumber': 3,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'اب',
        'progress': 0.45,
        'hurf': '',
    
      },
      {
        'lessonNumber': 4,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ت',
        'progress': 0.55,
        'hurf': '',
     
      },
      {
        'lessonNumber': 5,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ث',
        'progress': 0.65,
                'hurf': '',

     
      },
{
        'lessonNumber': 6,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ج',
        'progress': 0.75,
                'hurf': '',

     
      },
      {
        'lessonNumber': 7,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'ح',
        'progress': 0.85,
                'hurf': '',

     
      },
      {
        'lessonNumber': 8,
        'title': 'Alphabets',
        'subtitle': 'Single lesson',
        'arabicText': 'خ',
        'progress': 0.95,
                'hurf': '',

     
      
}




    ];

    return Scaffold
    (
      body: Column(children: [
          CustomAppBar(
            title: 'Learn Qaida',
            subtitle: 'Lorem ipsum',
          
            onBack: () {
              Navigator.pop(context);
            },
          ),
          SizedBox(height: 12.h),
             Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemCount: leaderboard.length,
                    itemBuilder: (context, index) {
                      final item = leaderboard[index];
            
                      return LessonProgressCard(
                        lessonNumber: item['lessonNumber'] as int,
                         title: item['title'] as String,
                          subtitle: item['subtitle'] as String, 
                          arabicText: item['arabicText'] as String,
                           progress: item['progress'] as double,
                           hurf: item['hurf'] as String,
                           );
                    },
                  ).paddingSymmetric(horizontal: 16.w),
                )
      ],)
    );
  }
}// LessonProgressCard(
//   lessonNumber: 1,
//   title: 'Alphabets',
//   subtitle: 'Single lesson',
//   arabicText: 'اب',
//   progress: 0.25,
// ),