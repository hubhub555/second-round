import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'スピンして次へ',
      themeMode: ThemeMode.dark, // => html class="dark" と同じ

      // ライトテーマ（今回はダークメインだけど一応入れる）
      theme: ThemeData(
        brightness: Brightness.light,
        textTheme: GoogleFonts.notoSansJpTextTheme(),
      ),

      // ダークテーマ（Tailwindの設定を移植）
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF221910), // background-dark
        textTheme: GoogleFonts.notoSansJpTextTheme().apply(
          bodyColor: Colors.grey[200], // text-gray-200 相当
          displayColor: Colors.grey[200],
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF48C25), // primary
        ),
      ),

      home: const SpinPage(),
    );
  }
}

class HomePageWidget extends StatelessWidget {
  const HomePageWidget({super.key});

  static const String routeName = 'HomePage';
  static const String routePath = '/';

  @override
  Widget build(BuildContext context) {
    return const SpinPage();
  }
}

class SpinPage extends StatelessWidget {
  const SpinPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // ここが slot-container 相当
        child: Container(
          height: 128,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.black.withOpacity(0.2), // demo 用
          ),
          child: Text(
            'スロット！', // slot-text 相当
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
