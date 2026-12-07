import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran_audio/quran_audio.dart';
import 'providers/settings_provider.dart';
import 'providers/quran_provider.dart';
import 'providers/audio_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await QuranAudio.init(enableSystemNotifications: true);
  final settings = SettingsProvider();
  await settings.load();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider(create: (_) => QuranProvider()),
        ChangeNotifierProvider(create: (_) => AudioProvider()),
      ],
      child: const QuranApp(),
    ),
  );
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return MaterialApp(
      title: 'القرآن الكريم',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: settings.themeMode,
      theme: _buildTheme(Brightness.light, settings.fontSize),
      darkTheme: _buildTheme(Brightness.dark, settings.fontSize),
      home: const HomeScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness, double fontSize) {
    final isDark = brightness == Brightness.dark;
    final primary = isDark ? const Color(0xFF0F3D2E) : const Color(0xFF1B5E20);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: brightness,
        primary: primary,
        secondary: isDark ? const Color(0xFFD4AF37) : const Color(0xFFC8A951),
      ),
      textTheme: GoogleFonts.amiriTextTheme(
        isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
      ).apply(fontSizeFactor: fontSize),
      scaffoldBackgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F5F0),
      appBarTheme: AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
