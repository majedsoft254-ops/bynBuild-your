import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('الوضع الداكن'),
            subtitle: Text(settings.themeMode == ThemeMode.dark ? 'مفعل' :
              settings.themeMode == ThemeMode.light ? 'معطل' : 'حسب النظام'),
            trailing: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode)),
                ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.settings_suggest)),
                ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode)),
              ],
              selected: {settings.themeMode},
              onSelectionChanged: (set) => settings.setThemeMode(set.first),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('حجم الخط'),
            subtitle: Slider(value: settings.fontSize, min: 0.8, max: 1.5, divisions: 7,
              label: '${(settings.fontSize * 100).round()}%', onChanged: settings.setFontSize),
          ),
          ListTile(
            title: const Text('السطوع'),
            subtitle: Slider(value: settings.brightnessLevel, min: 0.3, max: 1.0, divisions: 7,
              label: '${(settings.brightnessLevel * 100).round()}%', onChanged: settings.setBrightness),
          ),
        ],
      ),
    );
  }
}
