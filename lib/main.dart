import 'package:flutter/material.dart';
import 'services/daily_service.dart';
import 'ui/home_page.dart';
import 'ui/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DailyService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Daily',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1A0029),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2A003F),
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
      home: const SplashPage(),
    );
  }
}
