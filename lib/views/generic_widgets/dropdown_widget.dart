import 'package:structure/utils/basic_exports.dart';

class FilterDropdown extends StatefulWidget {
  @override
  _FilterDropdownState createState() => _FilterDropdownState();
}

class _FilterDropdownState extends State<FilterDropdown> {
  String _selectedValue = 'Daily';
  final List<String> _options = ['Daily', 'Weekly', 'Monthly'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: PopupMenuButton<String>(
        onSelected: (String value) {
          setState(() {
            _selectedValue = value;
          });
        },
        itemBuilder: (BuildContext context) {
          return _options.map<PopupMenuEntry<String>>((String value) {
            return PopupMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList();
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xffD9E5FF)),
            borderRadius: BorderRadius.circular(8),
            color: Color(0xffffffff),
          ),
          padding: EdgeInsets.all(8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _selectedValue,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 8),
              Icon(
                Icons.arrow_drop_down,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }


void showCustomDropdown(BuildContext context) {
  final RenderBox button = context.findRenderObject() as RenderBox;
  final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
  final RelativeRect position = RelativeRect.fromRect(
    Rect.fromPoints(
      button.localToGlobal(button.size.bottomLeft(Offset.zero), ancestor: overlay),
      button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
    ),
    Offset.zero & overlay.size,
  );

  showMenu<String>(
    context: context,
    position: position,
    items: _options.map((String value) {
      return PopupMenuItem<String>(
        value: value,
        child: Text(value),
      );
    }).toList(),
  ).then((String? value) {
    if (value != null) {
      setState(() {
        _selectedValue = value;
      });
    }
  });
}
}


PopupMenuItem<String> buildMenuItem(String text) {
  return PopupMenuItem<String>(
    value: text,
    height: 35.h,
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        color: Colors.black87,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}

PopupMenuItem<String> buildDivider() {
  return PopupMenuItem<String>(
    enabled: false,
    padding: EdgeInsets.zero,
    height: 1,
    child: Container(
      height: 1,
      color: const Color(0xffD9E5FF),
    ),
  );
}
class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final Path path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
