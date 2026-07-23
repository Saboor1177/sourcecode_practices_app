import 'package:flutter/material.dart';
import 'feature/view/user_view.dart';
import 'features/home/view/main_screen.dart';
import 'features/splash screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const UserView(),
      },
      home: const UserView(),
    );
  }
}
