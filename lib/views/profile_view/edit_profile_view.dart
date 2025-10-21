import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/dashboard/widget/custom_dashboard_app_bar.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(
        height: 230.h,
        containerHeight: 230.h,
        isImageInBackground: false,
        child: Column(children: []),
      ),
    );
  }
}
