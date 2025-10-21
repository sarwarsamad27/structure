import 'dart:ui';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:structure/utils/basic_exports.dart';

class CustomDropdownButton extends StatelessWidget {
  final List<String> items;
  final String? selectedValue;
  final Color? bgColor;
  final Color? iconsColor;
  final Color? borderColor;
  final double width;
  final ValueChanged<String?> onChanged;

  const CustomDropdownButton({
    this.bgColor,
    super.key,
    required this.items,
    required this.selectedValue,
    this.borderColor,
    this.iconsColor,
    required this.width,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 55.h,
          width: width,
          // padding: const EdgeInsets.symmetric(horizontal: 18.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: bgColor ?? Colors.white.withOpacity(0.1),
            border: Border.all(
              color: borderColor ?? Colors.white.withOpacity(0.5),
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              hint: Row(
                children: [
                  // Icon(
                  //   Icons.list,
                  //   size: 16.sp,
                  //   color: Colors.yellow,
                  // ),
                  Expanded(
                    child: Text(
                      'Select Item',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              items: items
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              value: selectedValue,
              onChanged: onChanged,
              buttonStyleData: const ButtonStyleData(
                // height: 50.h,
                // width: width,
                padding: EdgeInsets.only(left: 14, right: 14),
                // decoration: BoxDecoration(
                //   borderRadius: BorderRadius.circular(14),
                //   border: Border.all(
                //     color: Colors.black26,
                //   ),
                //   color: bgColor ?? Colors.white.withOpacity(0.1),
                // ),
                elevation: 2,
              ),
              iconStyleData: IconStyleData(
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  size: 27,
                  color: iconsColor ?? Colors.white,
                ),
                iconSize: 14,
                iconEnabledColor: Colors.yellow,
                iconDisabledColor: Colors.grey,
              ),
              dropdownStyleData: DropdownStyleData(
                maxHeight: 150.h,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.grey,
                ),
                // offset: const Offset(-20, 0),
                scrollbarTheme: ScrollbarThemeData(
                  radius: const Radius.circular(40),
                  thickness: MaterialStateProperty.all<double>(6),
                  thumbVisibility: MaterialStateProperty.all<bool>(true),
                ),
              ),
              menuItemStyleData: MenuItemStyleData(
                height: 40.h,
                padding: const EdgeInsets.only(left: 14, right: 14),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
