import 'package:structure/utils/basic_exports.dart';
import 'package:structure/views/generic_widgets/theme_change_dropdown.dart';

class CustomAuthAppbarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAuthAppbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 90.w,
      backgroundColor: Colors.transparent,
      leading: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Icon(Icons.arrow_back_ios),
          Text(
            'Back',
            style: context.labelMedium.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ).gestureDetector(onTap: () => Navigator.pop(context)),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: ThemeSelectorDropdown(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}
