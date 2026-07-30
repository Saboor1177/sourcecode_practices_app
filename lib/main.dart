import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/auth/view/login_screen.dart';
import 'features/home/view/main_screen.dart';
import 'features/home/view/storage_home_screen.dart';
import 'features/splash screen/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Storage initialization
  await GetStorage.init();
  await Hive.initFlutter();
  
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
        '/login': (context) => const LoginScreen(),
        // '/main_screen': (context) => const MainScreen(),
        '/storage_home': (context) => const StorageHomeScreen(),
      },
    );
  }
}
