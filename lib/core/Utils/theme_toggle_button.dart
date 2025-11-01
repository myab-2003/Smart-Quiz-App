import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/core/provider/theme_provider.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  IconData _getIcon(ThemeProvider themeProvider) {
    switch (themeProvider.themeMode) {
      case ThemeMode.dark:
        return Icons.dark_mode_rounded;
      case ThemeMode.light:
        return Icons.light_mode_rounded;
      default:
        return Icons.settings_brightness_rounded;
    }
  }

  String _getLabel(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return "Light";
      case ThemeMode.dark:
        return "Dark";
      case ThemeMode.system:
        return "System";
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return PopupMenuButton<ThemeMode>(
      tooltip: "Change Theme",
      icon: Icon(
        _getIcon(themeProvider),
        color: themeProvider.isDarkMode
            ? Colors.yellow[600]
            : Colors.orangeAccent,
        size: 40,
      ),
      onSelected: (mode) {
        themeProvider.setThemeMode(mode);
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: ThemeMode.system,
          child: Row(
            children: [
              const Icon(Icons.settings_brightness_rounded, size: 30),
              const SizedBox(width: 8),
              Text(_getLabel(ThemeMode.system)),
            ],
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.light,
          child: Row(
            children: [
              const Icon(Icons.light_mode_rounded, size: 30),
              const SizedBox(width: 8),
              Text(_getLabel(ThemeMode.light)),
            ],
          ),
        ),
        PopupMenuItem(
          value: ThemeMode.dark,
          child: Row(
            children: [
              const Icon(Icons.dark_mode_rounded, size: 30),
              const SizedBox(width: 8),
              Text(_getLabel(ThemeMode.dark)),
            ],
          ),
        ),
      ],
    );
  }
}
