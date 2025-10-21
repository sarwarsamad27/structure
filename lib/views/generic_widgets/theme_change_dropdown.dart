import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:structure/view_model/theme_provider.dart/theme_provider.dart';

class ThemeSelectorDropdown extends StatelessWidget {
const ThemeSelectorDropdown({super.key});

@override
Widget build(BuildContext context) {
final themeProvider = Provider.of<ThemeProvider>(context);


final themeNames = {
  'green': 'Green Theme',
  'blue': 'Blue Theme',
  'orange': 'Orange Theme',
  'purple': 'Purple Theme'
};

return DropdownButtonHideUnderline(
  child: DropdownButton<String>(
    value: themeProvider.currentId,
    icon: const Icon(Icons.color_lens_outlined, color: Colors.white),
    dropdownColor: Colors.white,
    items: themeNames.entries.map((entry) {
      return DropdownMenuItem<String>(
        value: entry.key,
        child: Text(
          entry.value,
          style: const TextStyle(color: Colors.black),
        ),
      );
    }).toList(),
    onChanged: (String? newValue) {
      if (newValue != null) {
        themeProvider.changeTheme(newValue);
      }
    },
  ),
);


}
}
